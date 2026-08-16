# VLEN-agnostic RVV lowering for Triton-CPU

> **2026-08-09 benchmark correction.** The original cycle tables below are
> historical and superseded by `dev_notes/benchmark_standardization.md` and
> `benchmarks/rvv_scalable/results/standardized-2026-08-09-v6/summary.md`.
> The standardized run uses one source tree, one LLVM 24 codegen/mca pair,
> expands complete logical work, counts spill/reload separately, and fixes a
> missing factor of eight in the old 2-D normalization. Do not cite the old
> 1.49-3.70x range.
>
> **Correctness audit:** the two concrete P0 counterexamples found during the
> audit are now fixed and regression-tested: non-neutral reduction `other`
> remains residual, and arbitrary scalar stores force refusal. Remaining P1+
> work (runtime differential validation and kernel-loop reconstruction) is
> tracked in `dev_notes/technical_gap_audit.md`; do not claim general semantic
> equivalence until that matrix is complete.

完整技術記錄：問題、貢獻、實作、IR 證據、量測、正確性、預期問答、缺口。

**一句話**：讓 Triton-CPU 在 RISC-V Vector 上產生 VLEN-agnostic 的碼——
受測動態路徑的向量 spill 為零；在標準化 LLVM 24 模型中，prefix folding 相對
strip-only 控制組降低完整工作量的 modeled cycles 1.26–2.30x。
速度的來源是把 Triton 已知、但降階會丟失、而 LLVM 結構上補不回來的
**prefix mask 結構**折進迴圈的 trip count。

| 檔案 | 內容 |
|---|---|
| **`README.md`（本檔）** | 全景、貢獻、IR 證據、量測、方法論、預期問答 |
| `benchmark_standardization.md` | 現行可重現量測方法、修正後數據與 artifacts |
| `sve_scalable_vector.md` | 同一套 VLA pass 的 Arm SVE 實作與標準化證據 |
| `technical_gap_audit.md` | correctness counterexample 與後續技術工作排序 |
| `scalable_vectorize_pass.md` | pass 的設計細節與踩過的坑 |
| `rvv_dynamic_vector_support.md` | 最初 PoC 的歷史記錄（matcher 版，**已刪除**） |
| `rvv_masked_add.md` | 最小可執行例子 |

---

# 1. 問題

## 1.1 Triton 的執行模型與 RVV 的錯配

Triton kernel 以 **block** 為單位撰寫，`BLOCK` 是編譯期常數：

```python
offs = pid * BLOCK + tl.arange(0, BLOCK)
mask = offs < n                          # 最後一塊通常不滿
x = tl.load(X + offs, mask, other=0.0)
```

一個 block 是一個「值」。編譯器要決定這 BLOCK 個元素如何攤到硬體上。

RVV（RISC-V Vector）的設計前提是 **VLEN 執行期才知道**：同一份 binary 應該在
VLEN=128 和 VLEN=1024 的機器上都能跑，靠 `vsetvli` 在執行期協商每輪處理幾個元素。

upstream Triton-CPU 的降階與這個前提直接衝突。

## 1.2 upstream 的做法：攤平成單一定長向量

`ConvertMemoryOps.cpp` 把整個 block 轉成一條固定寬度的向量指令。BLOCK=16 的
canonical add kernel，實際輸出（`triton-cpu-upstream`，已 canonicalize）：

```mlir
// A. upstream ── 沒有迴圈，整個 block 是一條指令
tt.func public @add_kernel(%arg0: !tt.ptr<f32>, %arg1: !tt.ptr<f32>,
                           %arg2: !tt.ptr<f32>, %arg3: i32) {
  %cst = arith.constant dense<[0,1,2,...,15]> : vector<16xi32>   // 索引向量
  %1  = arith.muli %0, %c16_i32 : i32
  %2  = vector.broadcast %1 : i32 to vector<16xi32>
  %3  = arith.addi %2, %cst : vector<16xi32>                     // offs
  %4  = vector.broadcast %arg3 : i32 to vector<16xi32>
  %5  = arith.cmpi slt, %3, %4 : vector<16xi32>                  // mask（向量）
  %7  = triton_cpu.ptr_to_memref %6 : <f32> -> memref<16xf32>
  %8  = vector.maskedload %7[%c0], %5, %cst_0 : ... into vector<16xf32>
  %11 = vector.maskedload %10[%c0], %5, %cst_0 : ... into vector<16xf32>
  %12 = arith.addf %8, %11 : vector<16xf32>
        vector.maskedstore %14[%c0], %5, %12 : ...
  tt.return
}
```

向量寬度 = BLOCK，編譯期定死。後果有兩個，都是真實量到的：

**(a) 暫存器爆掉。** VLEN=128 時 `vector<1024xf32>` 需要 256 個暫存器份量的資料。
BLOCK=1024 的 add kernel 產生 **1908 條指令、104 次 spill**。

**(b) 失去 VLEN 可攜性。** 拆法在編譯期決定，換 VLEN 就是另一份碼：

| BLOCK=1024 | zvl128b | zvl256b | zvl512b | zvl1024b | 相異指令流 |
|---|---|---|---|---|---|
| upstream | 1908 | 881 | 401 | 226 | **4** |

四個 VLEN 四份不同的機器碼。RVV 的核心賣點被丟掉了。

---

# 1.5 背景：strip-mining 與 scalable vector

後面通篇會用這兩個詞，先定義清楚。**兩者都是本工作引入的**——upstream Triton-CPU
兩個都沒有。

## 1.5.1 strip-mining：把一個大工作捲成迴圈

Strip-mining（分段）是把「一次處理 N 個元素」改寫成「重複處理，每次一小段
（a *strip*）」。這是編譯器的標準手法，通常用來讓工作量塞進暫存器或快取。

```
攤平（upstream）:   一條指令處理 BLOCK 個元素
                    ─────────────────────────────────────────
                    [ 0 .. .. .. .. .. .. .. .. .. .. BLOCK-1 ]

strip-mined（本工作）:  迴圈，每輪處理 W 個
                    ┌──────┬──────┬──────┬──────┬──────┬───┐
                    │strip0│strip1│strip2│strip3│strip4│尾 │
                    └──────┴──────┴──────┴──────┴──────┴───┘
                      每輪 W 個              最後一輪不滿
```

對應到 IR，就是多出一個 `scf.for`：

```mlir
scf.for %local = %c0 to %count step %width {
  ... 每輪處理 %width 個元素 ...
}
```

**為什麼這對 RVV 是必要的**：upstream 的 `vector<1024xf32>` 需要 256 個暫存器
份量的資料，硬體只有 32 個向量暫存器，差額全靠 spill 補（實測 104 次）。
strip-mining 讓每輪的工作量**固定等於硬體裝得下的量**，與 BLOCK 無關，
所以 spill 恆為 0。

## 1.5.2 scalable vector：寬度是執行期的型別

光有迴圈還不夠——`W`（每輪幾個）要填多少？填常數就又綁死了 VLEN。

MLIR 有一種型別能表達「寬度執行期才知道」的向量，寫成方括號：

```mlir
vector<4xf32>     // 定長：就是 4 個 f32
vector<[4]xf32>   // scalable：4 × vscale 個 f32，vscale 執行期才知道
```

`vscale` 是一個**執行期常數**，由硬體決定。在 RISC-V 上 `vscale = VLEN / 64`：

| VLEN | vscale | `vector<[4]xf32>` 實際寬度 | LMUL |
|---|---|---|---|
| 128 | 2 | 8 個 f32 | 2 |
| 256 | 4 | 16 個 f32 | 2 |
| 1024 | 16 | 64 個 f32 | 2 |

注意最右欄：**LMUL（暫存器群組大小）不變**。`LMUL = K × elemBits / 64`，
只跟型別裡的 `K` 和元素寬度有關，**與 VLEN 無關**。這就是暫存器壓力恆定的原因，
也是為什麼同一份機器碼能跑遍所有 VLEN。

所以迴圈步長寫成：

```mlir
%vscale = vector.vscale                       // 執行期值
%width  = arith.muli %vscale, %c4 : index     // W = 4 × vscale
scf.for %local = %c0 to %count step %width { ... }
```

pass 裡 `K` 由 `min-elements` option 控制（預設 4，對 f32 給出 LMUL=2，對齊 LLVM
的 `-riscv-v-register-bit-width-lmul` 預設值）。**元素越寬 lane 越少**，
讓暫存器佔用與資料型別無關：

```cpp
laneCount = std::max<int64_t>(1, minElements * 32 / widestBits);
// f32 → 4；f16 → 8；f64 → 2
```

實測 f16 kernel 拿到 `vector<[8]xf16>`、步長 `8*vscale`，正如預期。

## 1.5.3 尾巴怎麼辦：mask vs AVL

`count` 不一定被 `W` 整除，最後一輪不滿。兩種處理方式，**這正是本工作的核心分歧點**：

| 方式 | 做法 | RVV 代價 |
|---|---|---|
| **mask** | 造一個布林向量標記哪些 lane 有效 | 要先造索引向量（`vid.v`+`vadd.vx`），再比較（`vmslt.vx`），還要切 SEW/LMUL |
| **AVL** | 告訴硬體「這輪只做 n 個」 | 一條 `vsetvli`，硬體自己處理尾巴 |

RVV 原生支援第二種：`vsetvli rd, avl, ...` 的 `avl`（application vector length）
就是「這輪要處理幾個元素」。LLVM 對應的介面是 **VP（vector-predicated）
intrinsic**，簽名同時吃 mask 和 evl：

```llvm
llvm.vp.load(ptr, mask, evl)
```

本工作新增的 `triton_cpu.vp_load` / `vp_store` / `vp_merge` 就是這組介面在
TritonCPU dialect 的對應（§4.1）。

**§2 的整個論點就是：Triton 的 mask 可以證明成前綴形狀，因而能從「mask 欄位」
搬到「evl 欄位」；而降階之後這個證明就做不到了。**

---

# 2. 貢獻

基準線是 **upstream Triton-CPU** —— 唯一存在的既有實作。相對於它，下面每一項都是
本工作產生的：

| | upstream | 本工作 |
|---|---|---|
| 迴圈 | 無 | strip-mined `scf.for` |
| 向量寬度 | `vector<BLOCKxT>`，編譯期定死 | `vector<[K]xT>`，執行期 = K×vscale |
| mask | 向量暫存器，帶進每個 memory op | 折成迴圈 trip count（RVV 的 AVL） |
| spill（BLOCK=1024） | 104 | **0** |
| 跨 VLEN 機器碼 | 4 份不同 | **1 份** |
| 相對效能 | 1.00x | **1.49–3.70x**（七個 kernel） |

## 2.1 內部分解：哪一半負責什麼

整包都是貢獻，但兩個組成部分負責的東西不同，這個區分對理解結果很重要：

| 組成 | 解決什麼 | 證據 |
|---|---|---|
| **strip-mining**（迴圈 + scalable vector） | **正確性與可攜性**：spill 歸零、一份 binary 跑遍所有 VLEN | spill 104→0；四個 VLEN 指令流雜湊相同 |
| **prefix-mask 折疊** | **速度** | 見下方 A/B 對照組 |

本工作內建一個 A/B 開關（`fold-prefix-mask=false`），只關掉折疊、其他完全不變。
於是每個量測都有第三欄：

| kernel | upstream | 只做 strip-mining | 加上折疊 |
|---|---|---|---|
| masked add BLOCK=256 | 355 | 347（1.02x） | **153（2.32x）** |
| sum reduction | 592 | 307（1.93x） | **205（2.89x）** |
| streaming K-loop | 255 | 293（0.87x） | **69（3.70x）** |
| 2D elementwise | 295 | 362（0.81x） | **153（1.93x）** |

**只做 strip-mining 的那一欄，速度大致與 upstream 打平**（0.81–1.93x，多數在 1.0
附近）—— 它買到的是 spill 歸零與 VLEN 可攜，不是速度。**速度全部來自折疊。**

七個 kernel 一致。這個分解不是事後解釋，是靠內建對照組量出來的。

## 2.2 折疊為什麼是有洞見的部分

因為它是唯一一個「**下游補不回來**」的資訊。

Triton 的 `mask = offs < n` 是一個編譯期可證的**單調前綴**：前面一段 lane 全開、
之後全關。降階成迴圈之後，這個結構事實消失了 —— 下游看到的只是「迴圈本體裡有個
條件」。

而 LLVM 沒有機制把它恢復：

- **不是 legality failure，不是 cost model rejection。** 六個變體全部回報
  `remark: vectorized loop`，`-Rpass-missed` / `-Rpass-analysis` **零 remark**。
  LLVM 認為它成功了，不會給使用者任何提示。
- **不是 tail-folding style 的選擇。** 強制
  `--force-tail-folding-style=data-with-evl`，輸出**一個 bit 都沒變**。
- **機制上**：`LoopVectorizationLegality::canFoldTailByMasking()` 只檢查
  `TheLoop->getExitingBlock() != TheLoop->getLoopLatch()`，也就是**迴圈本身的
  trip count 與 exiting 結構**；body 裡的 predicate 不在它的視野內。要把單調
  predicate 翻譯成迭代空間的縮短，需要 **index set splitting** ——
  `grep -ri "indexsplit|index set split" llvm/lib llvm/include` 在 LLVM 24 這棵樹
  裡**零命中**。

### 代價有多大

用 C 當代理直接量 LLVM 的行為（clang-21 前端 + LLVM 24，riscv64 `+m,+v,+zbb`）。
同一個 masked add，唯一差別是 mask 的寫法：

| 寫法 | 迴圈本體指令 | `vsetvli`/輪 | 索引向量 op | mca cycles/100 iter |
|---|---|---|---|---|
| 折進 trip count | **13** | **1** | **0** | **426** |
| predicate 直接對 induction variable | 16 | 2 | 2 | 521 |
| predicate 對衍生 offset | 18 | 4 | 3 | 806 |
| `tl.load(p, mask, other=0)` 形式 | 20 | 5 | 3 | 878 |

最後一列正是 Triton 最常見的 idiom，也是最差的。

**貴的不是 masking。** 對照組 `h_nonprefix`（真正 data-dependent 的 mask，
`if (pred[off])`）只要 **16 條指令 / 1 個 `vsetvli`** —— 比 prefix mask 的形式
**還便宜**。貴的是 LLVM 為了算出那個 mask 必須每輪物化一個 i64 索引向量
（`vid.v` + `vadd.vx` + `vmslt.vx`，e64 LMUL=4，還要來回切 SEW/LMUL）。

### 不是 RVV 特有

x86-64 `skylake-avx512` 同樣的模式，差距更大（6 vs 15 條，2.5x）。所以這是
**LoopVectorize 層的行為**，Triton 層的修法對所有 CPU target 都有效。

### 穩健性

| 假設 | 結果 |
|---|---|
| 是 i32→i64 索引推廣的假象 | **排除**：全 i64 鏈與 i32 鏈數字**完全相同** |
| 只在特定 BLOCK 出現 | **排除**：BLOCK 32/64/128/256/1024 逐格相同 |
| 只在 f32 出現 | **排除**：f64 / i16 同樣模式 |
| RVV 特有 | **排除**：x86 AVX-512 同樣且更嚴重 |
| tail-folding style 的 cost model 選擇 | **排除**：強制 EVL 輸出零變化 |
| upstream 已經有做 | **排除**：mask 一律當向量帶著走 |

# 3. 走過的死路

記錄下來因為它們界定了搜尋空間。

## 3.1 廣撒網：LLVM 從迴圈救得回什麼

12 種 Triton 相關的計算形狀寫成 C 純量迴圈（`scratchpad/probe.c`）：

| 形狀 | LLVM 自動向量化 |
|---|---|
| elementwise、reduce、reverse、deinterleave、gather、int4 unpack、2D reduce、16×16 transpose、softmax | **全部成功** |
| **cumsum、histogram、argmax** | **失敗** |

三個失敗全是 **cross-lane**：結果無法由「各 lane 獨立處理」得到，而 LLVM 的迴圈
向量化模型就是「打包 N 次獨立迭代」，結構上做不到。

第二層發現：Triton-CPU 現有的 `ConvertScanOp` 用 `vector.shuffle`，而 MLIR 明文
**不支援 scalable vector**（`AnyFixedVectorOfAnyRank`，洗牌遮罩必須是編譯期常數）。
所以這一類**既是 LLVM 救不回來的、也是現有實作無法 VLEN-agnostic 的**。
但它需要 `vslideup.vx` 那條線，是獨立工作，本工作不碰。

## 3.2 runtime stride：查證後主動廢案

一度以為「LLVM 對執行期 stride 不產生 `vlse32.v`」是缺口。自建 LLVM 24 實測確認：
`strided_const` → `vlse32.v`；`strided_rt` → `bne a3, a7, .LBB` 版本化 stride==1
＋純量 fallback。源碼裡也還留著 `// TODO: Support non-constant loop invariant stride.`

但這是「LLVM 還沒做」而非「做不到」，且 Triton 自己也把 stride 當未知變數。
**主動放棄**，不是失敗而是範圍界定。

## 3.3 量測紀律（踩出來的）

- **一定要有對照組**，隔離所宣稱的變因。本工作的對照組是一個 pass option
  （`fold-prefix-mask=false`），其他完全不變。
- **不要拿手寫的理想 C 當代表。** 第一批 probe 全用 `restrict` + 乾淨 induction
  variable，是 LLVM 的最佳情況；換成 Triton 實際產生的形狀，結論就變了。
- **迴圈本體抽取會出錯。** `loopbody.py` 只看 block 最後一條指令找 back edge，
  遇到 `bnez` 後接 `j` 的 block 就誤選純量 epilogue，害兩張表作廢。重寫成
  `measure.py`（任何一條分支都算）並人工核對 asm。
- **regex 解析程式碼會騙人。** 第一版覆蓋率稽核用 regex 切函式本體，回報 matmul
  會轉換——顯然錯的。改用 `ast`。
- **BLOCK=1024 是有利的極端值**，主流 32–256，兩者都報。

---

# 4. 實作

## 4.1 改動的檔案

### 新增

| 檔案 | 行數 | 作用 |
|---|---|---|
| `third_party/cpu/lib/TritonToTritonCPU/ScalableVectorize.cpp` | 1086 | **主 pass** |
| `test/TritonCPU/scalable-vectorize.mlir` | 218 | 1D：6 kernel × 3 層 |
| `test/TritonCPU/scalable-vectorize-stages.mlir` | 150 | 迴圈交換、reduction、softmax |
| `test/TritonCPU/scalable-vectorize-2d.mlir` | 142 | 雙軸折疊、row-wise softmax |
| `test/TritonCPU/scalable-vectorize-refused.mlir` | 90 | 必須完整拒絕的 kernel |
| `python/test/unit/cpu/test_scalable_vectorize_tripcount.py` | 94 | 折疊算術窮舉測試 |

### 修改（+292 / −8）

| 檔案 | 改了什麼 |
|---|---|
| `include/triton/Dialect/TritonCPU/IR/TritonCPUOps.td` | 新增 `vp_load` / `vp_store` / `vp_merge` 三個 op |
| `third_party/cpu/lib/TritonCPUToLLVM/MemoryOpToLLVM.cpp` | 三個 op 降到 `llvm.intr.vp.*` |
| `third_party/cpu/include/TritonToTritonCPU/Passes.td` | 註冊 pass 與兩個 option |
| `third_party/cpu/include/TritonToTritonCPU/Passes.h` | pass 建構函式宣告 |
| `third_party/cpu/lib/TritonToTritonCPU/CMakeLists.txt` | 加入新檔 |
| `third_party/cpu/lib/TritonToTritonCPU/ConvertMemoryOps.cpp` | **刪除**舊的 `RvvScalableAddConversion` matcher（約 300 行）與其 option |
| `third_party/cpu/triton_cpu.cc` | Python binding |
| `third_party/cpu/backend/compiler.py` | pipeline 接線、`CPUOptions` 欄位 |
| `python/src/llvm.cc` | cross-target 編譯（`llvm.set_target`）|
| `lib/Analysis/AxisInfo.cpp` | 崩潰修正：`cast<TensorType>` → `cast<ShapedType>`（CPU 後端會在 tensor 已被改寫成 vector 之後才跑到這個分析）|

### 新增的三個 op

```tablegen
def TTC_VpLoadOp  : TTC_Op<"vp_load">  { (ins TT_Ptr:$base, I32:$evl,
                                              Optional<AnyVector>:$mask); }
def TTC_VpStoreOp : TTC_Op<"vp_store"> { (ins AnyVector:$value, TT_Ptr:$base,
                                              I32:$evl, Optional<AnyVector>:$mask); }
def TTC_VpMergeOp : TTC_Op<"vp_merge"> { (ins AnyVector:$value, AnyVector:$other,
                                              I32:$evl, Optional<AnyVector>:$mask); }
```

`(mask, evl)` 這對參數**正是 LLVM VP intrinsic 的簽名**，不是我們發明的介面。
需要獨立的 TritonCPU-level op 是因為本 pass 跑在 TTIR 層，那時指標還是 `!tt.ptr`
而非 `!llvm.ptr`。

降階（`MemoryOpToLLVM.cpp`）：

```cpp
// VP intrinsic 同時吃 mask 和 element count。count 已經處理了尾巴，
// 所以只有在折疊吃不掉的 residual mask 存在時才需要真的 mask。
static Value getVpMask(ConversionPatternRewriter &rewriter, Location loc,
                       VectorType vecTy, Value residual) {
  if (residual)
    return rewriter.getRemappedValue(residual);
  return LLVM::ConstantOp::create(rewriter, loc, maskTy,
             SplatElementsAttr::get(maskTy, rewriter.getBoolAttr(true)));
}
```

## 4.2 pass 的整體結構

`ScalableVectorize.cpp`（1086 行）核心是一個 `ScalableVectorizer` 類別，
**per-function** 實例化。介面只有一個：

```cpp
LogicalResult run() {
  if (failed(analyze()))    // 純檢查，不改動 IR
    return failure();       // failure = 這個 function 走原本的定寬路徑
  convert();                // 只在 analyze 成功後執行
  return success();
}
```

**analyze 與 convert 嚴格分離**是刻意的：`analyze()` 一個 op 都不改，
所以拒絕一個 function 的成本是零、也絕不會留下半轉換的 IR。
pass driver 對 failure 的處理是**忽略**：

```cpp
mod.walk([&](triton::FuncOp func) {
  // Failure only means this function stays on the fixed-width path.
  (void)ScalableVectorizer(func, axisAnalysis, minElements, foldPrefixMask).run();
});
```

### 內部狀態

| 欄位 | 意義 |
|---|---|
| `shape` | block 的形狀（1D 或 2D）；最內軸是被向量化的那個 |
| `laneCount` | 型別裡的 `K`，由 `minElements` 與最寬元素推出 |
| `memoryOps` | 所有 `tt.load` / `tt.store`（含 kernel 迴圈內的） |
| `conjuncts[op]` | 該 op 的 mask 攤平後的合取項 |
| `foldedConjuncts[axis]` | 折進該軸迴圈的合取項 |
| `residualConjuncts[op]` | 折不掉、留成 mask 向量的部分 |
| `stages` / `stageStores` / `stageReductions` | reduction 切出來的階段劃分 |
| `stripValues` | 轉換期的 memo：原 tensor 值 → strip 型別的值 |
| `basePointers` | 指標的 lane-0 純量見證（per row 重算） |
| `scalarReplacements` | reduction 結果 → 該列的純量 |
| `evl` / `rowIndex` / `localOffset` | 當前迴圈上下文 |

## 4.3 `analyze()`：白名單式的 gate

`analyzeRegion()` 遞迴走過 function body，**每個 op 都必須落入一個已知類別**，
否則整個 function 拒絕。這是白名單不是黑名單——沒見過的 op 一律拒絕，不猜。

```cpp
for (Operation &op : body) {
  if (isa<triton::ReturnOp>(op))                    { /* 必須無 operand */ }
  if (auto forOp = dyn_cast<scf::ForOp>(op))        { /* kernel 迴圈，見 4.6 */ }
  if (!hasTensorEdge(&op))                          { /* 純量 op，要求 pure */ }
  if (auto load  = dyn_cast<triton::LoadOp>(&op))   { /* 要求 contiguous */ }
  if (auto store = dyn_cast<triton::StoreOp>(&op))  { /* 同上 */ }
  if (auto reduce= dyn_cast<triton::ReduceOp>(&op)) { /* 見 4.7 */ }
  if (isa<SplatOp, MakeRangeOp, ExpandDimsOp, BroadcastOp>(&op)) { ... }
  if (isa<triton::AddPtrOp>(&op))                   { /* 只能流向 memory op */ }
  if (op.hasTrait<OpTrait::Elementwise>() && !isTrappingElementwise(&op)) { ... }
  return failure();                                 // 其餘一律拒絕
}
```

幾個判斷值得展開：

**contiguity 是唯一的存取判準**（不看指標怎麼算出來的）：

```cpp
bool isContiguousPointer(Value ptr) {
  AxisInfo *info = axisAnalysis.getAxisInfo(ptr);
  return info && info->getContiguity().size() == shape.size() &&
         info->getContiguity(innerAxis()) == innerExtent() &&
         canComputeScalarValue(ptr);
}
```

**指標張量絕不物化成向量**，所以它只能流向 memory op（或更多指標算術）：

```cpp
bool pointerUsesAreAddressOnly(Value value) {
  return llvm::all_of(value.getUsers(), [&](Operation *user) {
    if (auto load  = dyn_cast<triton::LoadOp>(user))  return load.getPtr() == value;
    if (auto store = dyn_cast<triton::StoreOp>(user)) return store.getPtr() == value;
    if (isa<triton::AddPtrOp, triton::SplatOp>(user))
      return llvm::all_of(user->getResults(),
                          [&](Value r){ return pointerUsesAreAddressOnly(r); });
    return false;                                   // 拿去當資料用 → 拒絕
  });
}
```

**會 trap 的 elementwise 不能無遮罩跑**（部分 strip 的尾端 lane 是越界垃圾）：

```cpp
static bool isTrappingElementwise(Operation *op) {
  return isa<arith::DivSIOp, arith::DivUIOp, arith::RemSIOp, arith::RemUIOp,
             arith::CeilDivSIOp, arith::CeilDivUIOp, arith::FloorDivSIOp>(op);
}
```

**block shape 的判定**（踩過坑，見 `scalable_vectorize_pass.md`）：不能只看 rank，
因為 `tt.expand_dims` 會先產生 `tensor<4x1>`；要取**元素數最多**的：

```cpp
int64_t elements = 0;
func.walk([&](Operation *op) {
  for (Type type : op->getResultTypes()) {
    auto tensorTy = dyn_cast<RankedTensorType>(type);
    if (!tensorTy || !tensorTy.hasStaticShape()) continue;
    if (tensorTy.getNumElements() > elements) {
      elements = tensorTy.getNumElements();
      shape.assign(tensorTy.getShape().begin(), tensorTy.getShape().end());
    }
  }
});
```

## 4.4 mask 的 ∧-分解

每個 mask 攤平成合取樹（純語法遞迴，唯一認的是 `arith.andi`）：

```cpp
static void flatten(Value mask, SmallVectorImpl<Value> &conjuncts) {
  if (!mask) return;
  if (auto andOp = mask.getDefiningOp<arith::AndIOp>()) {
    flatten(andOp.getLhs(), conjuncts);
    flatten(andOp.getRhs(), conjuncts);
    return;
  }
  conjuncts.push_back(mask);
}
```

### 前綴判定（per-axis）

一個 conjunct 沿某個軸是前綴，若它在該軸**遞增**、在**其餘每個軸平坦**：

```cpp
for (unsigned dim = 0; dim < shape.size(); ++dim) {
  if (dim == axis) {
    if (lowerInfo->getContiguity(dim) != shape[dim] ||
        upperInfo->getConstancy(dim)  != shape[dim]) return std::nullopt;
  } else if (lowerInfo->getConstancy(dim) != shape[dim] ||
             upperInfo->getConstancy(dim) != shape[dim]) {
    return std::nullopt;
  }
}
```

**少了「其餘軸平坦」這個條件就是錯的**：那樣這個條件就不是單一軸的性質，
折進該軸的迴圈會關掉不該關的 lane。

另外要求比較式定義在 function 的頂層 block——trip count 在迴圈外算一次，
隨 kernel 迴圈變動的 bound 不能搬過去：

```cpp
if (!cmp || cmp->getBlock() != &func.getBody().front())
  return std::nullopt;
```

支援四種 predicate，`sgt`/`ugt` 交換左右операнд後等價於 `slt`/`ult`。

### 交集規則（合法性的核心）

縮短 trip count 一次關掉迴圈裡**所有** op 的尾端 lane，所以 conjunct 只有守住
**每一個** memory op 時才能折。實作是集合交集，**未遮罩的 op 集合為空 →
交集自動變空 → 全面禁止折疊**，不需要特判：

```cpp
bool first = true;
SmallVector<Value> shared;
for (Operation *op : memoryOps) {
  SmallVector<Value> prefixes;
  for (Value conjunct : conjuncts[op])
    if (foldableAxis(conjunct)) prefixes.push_back(conjunct);
  if (first) { shared = std::move(prefixes); first = false; continue; }
  llvm::erase_if(shared, [&](Value c){ return !llvm::is_contained(prefixes, c); });
}
for (Value conjunct : shared) {
  unsigned axis = *foldableAxis(conjunct);
  foldedConjuncts[axis].push_back(*matchPrefixConjunct(conjunct, axis));
}
```

### trip count 的產生

```cpp
Value emitTripCount(Location loc, unsigned axis) {
  Type i64 = rewriter.getI64Type();                       // ← 全程 i64
  Value blockConst = ...getI64IntegerAttr(shape[axis]);
  Value count = blockConst;
  for (const PrefixConjunct &c : foldedConjuncts.lookup(axis)) {
    Value lower = widen(loc, lane0(c.lower), c.isSigned);  // 見證：元素 (row,0)
    Value upper = widen(loc, lane0(c.upper), c.isSigned);
    Value diff  = arith::SubIOp::create(rewriter, loc, upper, lower);
    Value nn    = arith::MaxSIOp::create(rewriter, loc, diff, zero);
    Value cap   = arith::MinSIOp::create(rewriter, loc, nn, blockConst);
    count = arith::MinSIOp::create(rewriter, loc, count, cap);
  }
  return arith::IndexCastOp::create(rewriter, loc, rewriter.getIndexType(), count);
}
```

**i64 不是保險是必需**：在 offset 型別裡 `upper - lower` 會溢位，夾擠後變成錯誤的
（甚至負的）迴圈次數，`scf.for` 一次都不跑卻不報錯。窮舉測試證明了這點（§7.1）。

## 4.5 純量見證：`lane0()`

指標與 bound 都需要「元素 (row, 0) 的純量值」。這**不是新寫的分析**，
是複用既有的 `ScalarizeInterface`（`ScalarizeUsingForOps` pass 用來做逐元素迴圈的
同一套遞迴切片）：

```cpp
Value lane0(Value tensor) {
  auto tensorTy = cast<RankedTensorType>(tensor.getType());
  if (!isRank2()) {                              // 1D：常數索引，會被折掉
    static constexpr int64_t zero[1] = {0};
    return computeScalarValue(tensor.getDefiningOp(), tensor,
                              ArrayRef<int64_t>(zero), rewriter);
  }
  // 2D：列是執行期值，用 ValueRange 版本
  SmallVector<Value> indices{rowIndex};
  if (tensorTy.getRank() == 2)
    indices.push_back(arith::ConstantIndexOp::create(rewriter, tensor.getLoc(), 0));
  return computeScalarValue(tensor.getDefiningOp(), tensor,
                            ValueRange(indices), rewriter);
}
```

`ScalarizeInterface` 對 `SplatOp`（回傳 src）、`MakeRangeOp`（`start + index`）、
`BroadcastOp`（把被廣播的維度索引換成 0）、`ExpandDimsOp`（刪掉該維索引）、
以及一整批 `arith` elementwise op 都有實作，**遞迴組合**。所以
`(pid*BLOCK + arange) // 2 * 2` 這種任意算術鏈也能切，不需要 pattern。

## 4.6 `convert()`：三層迴圈巢狀

```
convert()
 ├─ 前置：vscale、width、兩個 trip count
 ├─ [rank 2] scf.for row  ────────────────┐  外軸，純量
 │   └─ emitRow()                         │
 │       ├─ 每列的指標見證 lane0(ptr)      │
 │       └─ for stage in 0..numStages:    │
 │            emitStage()  ───────────────┼─┐
 │              └─ scf.for local (strip)  │ │  內軸，scalable
 │                   ├─ evl = min(剩餘, W)│ │
 │                   ├─ [kernel 迴圈]     │ │  ← 交換後在這裡
 │                   ├─ strip(store 值)   │ │
 │                   └─ vp_store          │ │
 │            └─ vector.reduction ────────┼─┘  reduction 的 horizontal 步驟
 └─ 移動 scalar store、刪除原 cone
```

兩個 trip count 都在列迴圈**之前**算：列數在第 0 列取見證，內軸 bound 依分類規則
就與列無關。

`emitStage()` 的骨架（reduction 的累加器是 `scf.for` 的 `iter_args`）：

```cpp
auto loop = scf::ForOp::create(rewriter, loc, zero, count, width, inits);
rewriter.setInsertionPointToStart(loop.getBody());
Value local   = loop.getInductionVar();
Value tail    = arith::SubIOp::create(rewriter, loc, count, local);
Value evlIdx  = arith::MinUIOp::create(rewriter, loc, tail, width);
evl           = arith::IndexCastOp::create(rewriter, loc, i32Ty, evlIdx);
localOffset   = arith::IndexCastOp::create(rewriter, loc, i64Ty, local);
stripValues.clear();                       // 每個 stage 重新計算，不跨 stage 存活
```

### `strip()`：轉換的遞迴核心

把一個原 tensor 值轉成當前 strip 的 `vector<[K]xT>`，memo 化：

```cpp
Value strip(Value tensor) {
  if (Value cached = stripValues.lookup(tensor)) return cached;
  if (Value repl = scalarReplacements.lookup(tensor)) return repl;
  Operation *def = tensor.getDefiningOp();

  // 沿最內軸不變 → 根本不是向量，是這一列的純量廣播
  if (isPerRowValue(tensor))
    return vector::BroadcastOp::create(rewriter, loc, stripType(...),
                                       perRowScalar(tensor));

  if (auto expand = dyn_cast<ExpandDimsOp>(def))   result = strip(expand.getSrc());
  else if (auto bc = dyn_cast<BroadcastOp>(def))   result = strip(bc.getSrc());
  else if (auto ld = dyn_cast<triton::LoadOp>(def))result = emitLoad(ld);
  else if (auto fo = dyn_cast<scf::ForOp>(def))    result = emitKernelLoop(fo, n);
  else if (auto sp = dyn_cast<SplatOp>(def))       result = broadcast(sp.getSrc());
  else if (auto rg = dyn_cast<MakeRangeOp>(def))   result = emitMakeRange(rg);
  else if (auto cst= dyn_cast<arith::ConstantOp>(def)) result = splat constant;
  else {
    // Elementwise：在 strip 型別上原樣重建，不列舉 op 種類
    OperationState state(loc, def->getName());
    for (Value operand : def->getOperands())
      state.addOperands(isTensor(operand.getType()) ? strip(operand) : operand);
    for (Type type : def->getResultTypes()) state.addTypes(stripType(type));
    state.addAttributes(def->getAttrs());
    result = rewriter.create(state)->getResult(resultNumber);
  }
  stripValues[tensor] = result;
  return result;
}
```

最後那個 `else` 是整個 pass「不列舉 op 種類」的具體體現：**任何帶
`Elementwise` trait 的 op 都用 `OperationState` 原樣重建，只換型別**。
`arith.addf`、`math.exp`、`arith.select`、未來新增的 op，都不需要改這裡。

### kernel 迴圈的交換

```cpp
Value emitKernelLoop(scf::ForOp forOp, unsigned resultNumber) {
  // ① 先 strip 迴圈體用到的「外部值」——否則共用的 mask 會在迴圈內
  //    被建出來並快取，迴圈外的使用者就不 dominate
  forOp.getBodyRegion().walk([&](Operation *inner) {
    for (Value operand : inner->getOperands())
      if (isTensor(operand.getType()) &&
          !forOp.getBodyRegion().isAncestor(operand.getParentRegion()))
        external.push_back(operand);
  });
  for (Value v : external) strip(v);

  // ② 建新迴圈，tensor iter_args 改 strip 型別
  auto inner = scf::ForOp::create(rewriter, loc, forOp.getLowerBound(),
                                  forOp.getUpperBound(), forOp.getStep(), inits);

  // ③ 把舊迴圈體的純量 op 搬進來——它們透過指標見證取用、不走 strip()，
  //    舊迴圈被刪除時會一起消失
  for (Operation *op : scalars) op->moveBefore(inner.getBody(), inner.getBody()->end());
  rewriter.replaceAllUsesWith(forOp.getInductionVar(), inner.getInductionVar());

  // ④ 映射 block argument，遞迴 strip yield 值
  stripValues[forOp.getInductionVar()] = inner.getInductionVar();
  for (auto [outer, repl] : llvm::zip(forOp.getRegionIterArgs(), inner.getRegionIterArgs()))
    stripValues[outer] = repl;
}
```

①③ 都是實測崩潰後才加上的，見 `scalable_vectorize_pass.md`。

## 4.7 reduction 與 stage 切分

### 為什麼要切 stage

strip-mining 之後，一個 block 寬的值**不可能跨過 reduction 還活著**——
前一個 strip 的值早就被下一個 strip 覆蓋了。所以按 reduction 把計算切成階段，
**每階段一個 strip 迴圈**，後面的階段重新載入。

深度由 dataflow 決定：

```cpp
unsigned stageOf(Value value) {
  if (auto it = stages.find(value); it != stages.end()) return it->second;
  Operation *def = value.getDefiningOp();
  unsigned stage = 0;
  if (auto reduce = dyn_cast<triton::ReduceOp>(def))
    stage = stageOf(reduce->getOperand(0)) + 1;   // ← 純量要等那一趟跑完
  else
    for (Value operand : def->getOperands())
      stage = std::max(stage, stageOf(operand));
  stages[value] = stage;
  return stage;
}
```

softmax 有兩個 reduction → 三個 stage → 三趟。**這不是妥協，是讓暫存器用量與
BLOCK 無關的唯一辦法**，也正是手寫 softmax 的標準做法。

### reduction 的降階

從 `tt.reduce` 的 region 讀出 combining kind（region 必須恰好一個二元 op
＋ terminator，且該 op 結合兩個 region argument）：

```cpp
static std::optional<vector::CombiningKind> combiningKind(Operation *op) {
  return llvm::TypeSwitch<Operation *, std::optional<CK>>(op)
      .Case<arith::AddFOp, arith::AddIOp>([](auto){ return CK::ADD; })
      .Case<arith::MaximumFOp>([](auto){ return CK::MAXIMUMF; })
      ... // 13 種
      .Default([](Operation *){ return std::nullopt; });
}
```

累加器是 strip 型別的向量，用中性元素初始化；combine op **從原 region clone**
（不重新產生，所以 fastmath flag 等屬性自動保留）：

```cpp
Value operand = strip(reduction->op->getOperand(0));
Value safe    = VpMergeOp::create(rewriter, loc, operand.getType(), operand,
                                  neutrals[index], evl, Value());
IRMapping mapping;
mapping.map(reduction->combine->getOperand(0), loop.getRegionIterArg(index));
mapping.map(reduction->combine->getOperand(1), safe);
Operation *combined = rewriter.clone(*reduction->combine, mapping);
combined->getResult(0).setType(operand.getType());
```

`vp_merge` 是關鍵：`vp_load` 在 evl 之後留下**未定義值**，store 用同一個 evl
丟掉它們，但累加器會吃進去。`vp_merge` 在那些 lane 塞中性元素，
**而且不需要建索引向量**——否則就把好不容易消掉的東西加回來了。

中性元素依 kind 與型別產生（`neutralAttr`）：ADD→0、MUL→1、MAXIMUMF→−inf、
MINIMUMF→+inf、AND→全 1、MAXSI→INT_MIN、MINUI→UINT_MAX…

迴圈後一次 horizontal：

```cpp
Value horizontal = vector::ReductionOp::create(rewriter, loc, reduction->kind,
                                               loop.getResult(index));
scalarReplacements[reduction->op->getResult(0)] = horizontal;
// rank-1 kernel 的 reduce 結果本來就是純量，可以直接 RAUW；
// rank-2 的結果是「每列一個值」的 tensor，只有 scalarReplacements 有意義
if (!isTensor(reduction->op->getResult(0).getType()))
  rewriter.replaceAllUsesExcept(reduction->op->getResult(0), horizontal, reduction->op);
```

## 4.8 2D：外軸降成純量列迴圈

只向量化最內軸；外軸變成普通的 `scf.for ... step 1`。mask 折疊因此自然分軸
（`foldableAxis()` 逐軸試 `matchPrefixConjunct`）。

沿內軸不變的值**根本不是向量**，是這一列的純量：

```cpp
bool isPerRowValue(Value value) {
  if (isRowTensor(value.getType())) return true;         // rank-1 in a rank-2 kernel
  if (!isRank2() || !isBlockTensor(value.getType())) return false;
  AxisInfo *info = axisAnalysis.getAxisInfo(value);
  return info && info->getConstancy(innerAxis()) == innerExtent();
}

// 取那個純量：reduction 結果與 expand_dims 要結構性跟進（前者的 op 已經沒了，
// 後者是變 rank 的），其餘直接問見證機制
Value perRowScalar(Value value) {
  if (Value repl = scalarReplacements.lookup(value)) return repl;
  Operation *def = value.getDefiningOp();
  if (auto expand = dyn_cast_or_null<ExpandDimsOp>(def)) return perRowScalar(expand.getSrc());
  if (auto bc = dyn_cast_or_null<BroadcastOp>(def))      return perRowScalar(bc.getSrc());
  return lane0(value);
}
```

2D 的 reduction 沿內軸做 → 結果是**每列一個值**，累加器與 horizontal 都在列迴圈內。

## 4.9 降到 LLVM

三個 op 在 `MemoryOpToLLVM.cpp` 直接對應到 VP intrinsic：

| TritonCPU op | LLVM |
|---|---|
| `triton_cpu.vp_load` | `llvm.intr.vp.load(ptr, mask, evl)` |
| `triton_cpu.vp_store` | `llvm.intr.vp.store(val, ptr, mask, evl)` |
| `triton_cpu.vp_merge` | `llvm.intr.vp.merge(cond, true, false, evl)` |

mask 是 optional operand；沒有 residual mask 時填 all-true：

```cpp
static Value getVpMask(ConversionPatternRewriter &rewriter, Location loc,
                       VectorType vecTy, Value residual) {
  if (residual) return rewriter.getRemappedValue(residual);
  auto maskTy = VectorType::get(vecTy.getShape(), rewriter.getI1Type(),
                                vecTy.getScalableDims());
  return LLVM::ConstantOp::create(rewriter, loc, maskTy,
             SplatElementsAttr::get(maskTy, rewriter.getBoolAttr(true)));
}
```

RVV 後端把 all-true mask + evl 的 `vp.load` 降成 `vsetvli` + 無遮罩
`vle32.v`（§5.3 實測），這正是要的結果。

## 4.10 pipeline 位置

```python
# compiler.py, make_ttcir
if opt.rvv_scalable:
    if not opt.target_triple.startswith("riscv") or "+v" not in opt.target_features:
        raise ValueError(...)
    cpu.passes.ttcpuir.add_scalable_vectorize(
        pm, opt.rvv_scalable_min_elements or RVV_DEFAULT_MIN_ELEMENTS,
        opt.rvv_fold_prefix_mask)
cpu.passes.ttcpuir.add_scalarize(pm, True)
cpu.passes.ttcpuir.add_convert_memory_ops(pm, True, opt.assume_in_bounds)
```

**跑在所有既有 pass 之前**，因為它需要看到完整的、還沒被改寫的 block 計算。
拒絕的 function 原封不動流進下面的定寬 pipeline，**兩條路徑不互相干擾**。

# 5. IR 證據（before / after）

全部是實際 `triton-opt` 輸出，已 canonicalize。

## 5.1 canonical masked add（BLOCK=16）

**Before（upstream）** 見 §1.2：無迴圈，`vector<16xf32>`，`arith.cmpi` 產生
16 寬的 mask 向量，三個 `vector.masked{load,store}`。

**After（本工作，預設）：**

```mlir
tt.func public @add_kernel(%arg0: !tt.ptr<f32>, %arg1: !tt.ptr<f32>,
                           %arg2: !tt.ptr<f32>, %arg3: i32) {
  %1  = arith.muli %0, %c16_i32 : i32
  %vscale    = vector.vscale                              // 執行期向量長度
  %c4_vscale = arith.muli %vscale, %c4 : index            // 每輪 4×vscale 個

  // ── mask 折成 trip count：clamp(n - base, 0, 16)，全程 i64 ──
  %2 = arith.extsi %1    : i32 to i64
  %3 = arith.extsi %arg3 : i32 to i64
  %4 = arith.subi  %3, %2      : i64
  %5 = arith.maxsi %4, %c0_i64 : i64
  %6 = arith.minsi %5, %c16_i64 : i64
  %8 = arith.index_cast %7 : i64 to index

  %9  = tt.addptr %arg0, %1 : !tt.ptr<f32>, i32           // 純量 base
  %10 = tt.addptr %arg1, %1 : !tt.ptr<f32>, i32
  %11 = tt.addptr %arg2, %1 : !tt.ptr<f32>, i32

  scf.for %arg4 = %c0 to %8 step %c4_vscale {
    %12 = arith.subi  %8, %arg4       : index
    %13 = arith.minui %12, %c4_vscale : index             // evl = min(剩餘, 寬度)
    %14 = arith.index_cast %13 : index to i32
    %15 = arith.index_cast %arg4 : index to i64
    %16 = tt.addptr %9, %15 : !tt.ptr<f32>, i64
    %17 = triton_cpu.vp_load %16, %14 : <f32>, i32 -> vector<[4]xf32>
    %19 = triton_cpu.vp_load %18, %14 : <f32>, i32 -> vector<[4]xf32>
    %20 = arith.addf %17, %19 : vector<[4]xf32>
          triton_cpu.vp_store %20, %21, %14 : vector<[4]xf32>, <f32>, i32
  }
}
```

三個結構性差異：

| | upstream | 本工作 |
|---|---|---|
| 迴圈 | 無 | `scf.for` |
| 向量型別 | `vector<16xf32>`（=BLOCK，編譯期定死） | `vector<[4]xf32>`（=4×vscale，跟硬體走） |
| mask | `arith.cmpi ... : vector<16xi32>` 帶進 load/store | **消失**，變成迴圈外的純量 `%8` |

## 5.2 A/B 對照組：同一個 kernel，只關掉折疊

```mlir
// fold-prefix-mask=false ── 迴圈上界變回常數 16，索引向量與 mask 回來了
scf.for %arg4 = %c0 to %c16 step %c4_vscale {
  %7  = arith.index_cast %6 : index to i32          // evl（只處理 BLOCK 邊界）
  %9  = vector.broadcast %1 : i32 to vector<[4]xi32>
  %10 = vector.step : vector<[4]xindex>             // ← 索引向量
  %11 = vector.broadcast %arg4 : index to vector<[4]xindex>
  %12 = arith.addi %10, %11 : vector<[4]xindex>
  %13 = arith.index_cast %12 : vector<[4]xindex> to vector<[4]xi32>
  %14 = arith.addi %9, %13 : vector<[4]xi32>        // offs
  %16 = arith.cmpi slt, %14, %15 : vector<[4]xi32>  // ← mask，每輪重算
  %18 = triton_cpu.vp_load %17, %7, %16 : vector<[4]xi1> : ...
  %19 = arith.select %16, %18, %cst : ...           // other=0 語意
  ...
        triton_cpu.vp_store %23, %24, %7, %16 : vector<[4]xi1> : ...
}
```

**兩份輸出的差別完全侷限在 mask 的處理**：迴圈結構、scalable 型別、vp op 都一樣。
這就是把增益歸因到折疊的依據。

## 5.3 對應的 RISC-V 組語（BLOCK=256，rv64gcv，`llc -O3`）

```asm
;; ── upstream（無迴圈，394 條指令的前 12 條）──
	csrr	a5, vlenb
	li	a6, 120
	mul	a5, a5, a6
	sub	sp, sp, a5              ; ← 為 spill 挪出 120×vlenb 的堆疊
	li	a5, 32
	vsetvli	zero, a5, e32, m8, ta, mu
	vid.v	v24                     ; ← 索引向量
	vadd.vx	v16, v24, a6
	...                             ; 共 394 條、22 次 spill

;; ── 本工作，折疊 OFF（對照組）：20 條 ──
	minu	t2, t0, a6
	vsetvli	zero, t2, e64, m4, ta, ma   ; ← SEW/LMUL 切換 #1
	vid.v	v8                          ; ← 索引向量
	vadd.vx	v8, v8, a5
	vsetvli	zero, zero, e32, m2, ta, mu ; ← 切換 #2
	vnsrl.wi	v12, v8, 0
	vadd.vx	v8, v12, a4
	vmslt.vx	v0, v8, a3          ; ← mask 每輪重算
	vmv.v.i	v8, 0
	vmv.v.i	v10, 0
	vle32.v	v10, (a0), v0.t             ; ← masked load
	vle32.v	v8, (a1), v0.t
	vfadd.vv	v8, v10, v8
	vse32.v	v8, (a2), v0.t
	...
	bge	t1, a5, .LBB0_1

;; ── 本工作，折疊 ON（預設）：12 條 ──
	minu	t0, a7, a4
	vsetvli	zero, t0, e32, m2, ta, ma   ; ← 唯一一個 vsetvli，AVL 直接是剩餘量
	vle32.v	v8, (a0)                    ; ← unit-stride，無 mask
	vle32.v	v10, (a1)
	vfadd.vv	v8, v8, v10
	add	a5, a5, a4
	vse32.v	v8, (a2)
	add	a2, a2, a6
	add	a1, a1, a6
	add	a0, a0, a6
	sub	a7, a7, a4
	blt	a5, a3, .LBB0_1
```

## 5.4 reduction

```mlir
// 累加器是 strip 型別的向量，跟著迴圈跑；迴圈後一次 horizontal reduce
%10 = scf.for %arg3 = %c0 to %8 step %c4_vscale
      iter_args(%arg4 = %cst) -> (vector<[4]xf32>) {
  %14 = arith.index_cast %13 : index to i32                    // evl
  %17 = triton_cpu.vp_load %16, %14 : <f32>, i32 -> vector<[4]xf32>
  %18 = triton_cpu.vp_merge %17, %cst, %14 : vector<[4]xf32>   // ← 尾端塞中性元素
  %19 = arith.addf %arg4, %18 : vector<[4]xf32>
  scf.yield %19 : vector<[4]xf32>
}
%11 = vector.reduction <add>, %10 : vector<[4]xf32> into f32
      tt.store %arg1, %11 : !tt.ptr<f32>
```

`vp_merge` 是關鍵：`vp_load` 在 evl 之後留下**未定義值**，store 會用同一個 evl
丟掉它們，但累加器會把垃圾吃進去。`vp_merge` 在那些 lane 塞進中性元素，
**而且不需要建索引向量**（否則就把好不容易消掉的東西加回來了）。

## 5.5 2D block

```mlir
// 外軸 → 純量列迴圈（上界 %13 由 offs_m < M 折出）
scf.for %arg6 = %c0 to %13 step %c1 {
  %14 = arith.index_castui %arg6 : index to i32
  %15 = arith.addi %1, %14 : i32
  %16 = arith.muli %15, %arg3 : i32          // row * stride，純量
  %17 = tt.addptr %arg0, %16 : !tt.ptr<f32>, i32
  ...
  // 內軸 → strip 迴圈（上界 %6 由 offs_n < N 折出）
  scf.for %arg7 = %c0 to %6 step %c4_vscale {
    %28 = arith.index_cast %27 : index to i32                  // evl
    %31 = triton_cpu.vp_load %30, %28 : <f32>, i32 -> vector<[4]xf32>
    %33 = triton_cpu.vp_load %32, %28 : <f32>, i32 -> vector<[4]xf32>
    %34 = arith.addf %31, %33 : vector<[4]xf32>
          triton_cpu.vp_store %34, %35, %28 : vector<[4]xf32>, <f32>, i32
  }
}
```

**兩個 mask conjunct 各自折進對的迴圈，兩個都沒有留下 mask 暫存器。**
沿內軸不變的值（`offs_m`）根本不是向量：在某一列上它就是純量 `%15`。

---

# 6. 量測

> **本節數字已被標準化結果取代，僅保留作歷史紀錄。** 舊流程混合 whole-function
> 與 loop-body 單位，且 2D scalable 路徑漏乘 8 個 row iterations。現行結果與完整
> artifacts 見 `dev_notes/benchmark_standardization.md`。

## 6.1 方法

- RISC-V rv64gcv（`+m,+v,+zbb`），LLVM 24 `llc -O3`，VLEN=128
- `llvm-mca -mcpu=sifive-p670`
- **cycles 一律換算成「做完同樣工作量」**：定寬版是整個 function，strip-mined 版是
  迴圈本體 × 覆蓋同樣元素數所需的迭代數
- 三個變體同一份 TTIR 輸入、同一條後端 pipeline，只差前端 pass

## 6.2 結果

| kernel | upstream 靜態/spill/cycles | mask 對照組 | **本工作** | vs upstream |
|---|---|---|---|---|
| masked add BLOCK=64 | 65 / 3 / 85 | 20 / 0 / 107 | **12 / 0 / 57** | **1.49x** |
| masked add BLOCK=128 | 181 / 10 / 166 | 20 / 0 / 187 | **12 / 0 / 89** | **1.87x** |
| masked add BLOCK=256 | 394 / 22 / 355 | 20 / 0 / 347 | **12 / 0 / 153** | **2.32x** |
| masked add BLOCK=1024 | 1908 / 104 / 1397 | 20 / 0 / 1307 | **12 / 0 / 537** | **2.60x** |
| saxpy BLOCK=256 | 326 / 16 / 340 | — | **13 / 0 / 157** | **2.17x** |
| sum reduction BLOCK=256 | 216 / 12 / 592 | 17 / 0 / 307 | **10 / 0 / 205** | **2.89x** |
| streaming K-loop BLOCK=256 | 242 / 13 / 255 | 16 / 0 / 293 | **9 / 0 / 69** | **3.70x** |
| 2D elementwise 8×256 | 3469 / 199 / 295 | 27 / 0 / 362 | **13 / 0 / 153** | **1.93x** |

### 最重要的是對照組那一欄

mask 對照組**也做了 strip-mining、也是 0 spill**，但 cycles 跟 upstream 打平
（0.81–1.93x，多數在 1.0 附近）。**七個獨立 kernel 都指向同一件事：
strip-mining 本身幾乎不賺，全部增益來自折疊。**

折疊 vs 對照組（隔離變因後的純增益）：
1.88x / 2.10x / 2.27x / 2.43x（add，BLOCK 遞增）、1.50x（reduction）、
4.25x（K-loop）、2.37x（2D）。

## 6.3 VLEN 可攜性

BLOCK=1024，比較**指令流雜湊**（排除 ELF arch attribute 字串）：

| | zvl128b | zvl256b | zvl512b | zvl1024b | 相異指令流 |
|---|---|---|---|---|---|
| **本工作** | 29 | 29 | 29 | 29 | **1** |
| upstream | 1908 | 881 | 401 | 226 | 4 |

四個 VLEN 的組語**唯一差別是 `.attribute 5` 那行架構字串**，指令一條都沒變。

## 6.4 覆蓋率與天花板

40 個真實 tutorial kernel，`ast` 結構稽核（**上限**——稽核只模擬粗結構障礙，
pass 另外還要求 contiguity 等）：

| 階段 | 通過 | 主要障礙 |
|---|---|---|
| 直線 1D | 8/40 | 迴圈 27、2D 23、cross-lane 10 |
| ＋kernel 迴圈、reduction | 9/40 | 2D 23、迴圈 13 |
| **＋2D** | **16/40** | **`tl.dot`/`tl.trans` 16**、含 store 或巢狀迴圈 13、atomic 1 |

值得注意：加迴圈和 reduction 時只從 8 → 9，因為多數 kernel 被**多個**障礙同時
擋著，拆掉一個另一個還在。2D 才把它們一次推過門檻（解鎖 `naive_softmax`、
`softmax_kernel`、`_layer_norm_bwd_dwdb`、`_attn_fwd`/`_attn_bwd`、兩個 `gemv_kernel`）。

**剩下 16 個要 `tl.dot` —— 那需要 matmul micro-kernel，跟 strip-mining 是不同的
東西。這是本方法的天花板，而且我們知道它在哪。**

---

# 7. 正確性

三層，只有一層需要硬體：

| 層 | 要證明什麼 | 需要 RVV | 狀態 |
|---|---|---|---|
| ① 折疊算術 | count == mask 真正開啟的 lane 數 | 不用 | ✅ **窮舉證明** |
| ② 折疊合法性 | 什麼條件下折疊才合法 | 不用 | ✅ 已釘住 |
| ③ 端到端數值 | 浮點結果對不對 | 要 | ❌ **零** |

## 7.1 ① 窮舉：抓到一個真 bug

折疊是純整數運算，把 offset 位寬縮到 8 bit 後 `(base, n)` 只有三萬多種組合，
**全部跑一遍**跟參考語意（老實模擬 `mask[i] = (base +wrap i) < n`）比對。

| 路徑 | 錯誤數（BLOCK=16） |
|---|---|
| `ult`（無號） | **0**，任何 base、任何 n |
| `slt`（有號） | **576 / 32640** |

```
base = -128, n = 0        // pid*BLOCK 溢位後的值
真正 active 的 lane 數 = 16   (-128..-113 全部 < 0)
折疊算出來的 count = -128     ← remaining = n - base 在 i32 裡溢位
```

`count` 是負的 → `scf.for` 一次都不跑 → **什麼都不寫，而且完全不報錯**。
這種錯在真機上隨機測一百次都不見得碰得到。

**修法**（count 全程 i64）窮舉驗證 0 錯誤。

同一份測試也釘住「錯的確切條件」是**減法溢位**，跟 base 正負無關 ——
我第一次把它刻畫成 `base < 0`，**被測試打臉**（`base=16` 配極負的 `n` 一樣壞）。

## 7.2 ② 合法性：一個沒被寫下來的前提

`BLOCK` 必須是 **2 的冪**，否則 `base + lane` 會在 block 中間跨過整數環繞點，
mask 就不是前綴：

| BLOCK | mask 非前綴的反例數 |
|---|---|
| 4 / 8 / 16（2 的冪） | **0** |
| 6 / 12 | 510 |
| 20 | 1020 |

Triton 的 dialect verifier（`lib/Dialect/Triton/IR/Traits.cpp`）已強制這件事，
非 2 的冪連 IR 都建不出來。pass 裡的檢查是 **defense in depth** —— 不讓正確性靠
一個遠處的 invariant 默默撐著。

其他兩個合法性點：整數除法/取餘不能無遮罩跑（尾端 lane 是越界垃圾會 trap，
直接讓整個 function 退回定寬路徑）；超過 evl 的 lane 是垃圾但**可證不被觀察**，
因為所有 store 和所有累加器都被同一個 evl 夾住。

## 7.3 ③ 缺口

機器上沒有 RVV emulator。QEMU user-mode 從 7.0 起支援 RVV 1.0（apt 源只有 6.2，
太舊，要自己編）。**這是唯一的 hard blocker，是環境問題不是設計問題。**

在補上之前只能說「IR 與組語層面驗證過、折疊算術窮舉證明過」，
**不能說「跑起來是對的」**。

---

# 8. 測試

| 檔案 | 內容 |
|---|---|
| `scalable-vectorize.mlir` | 6 kernel × 3 層（TTIR / A-B 對照 / LLVM vp intrinsic） |
| `scalable-vectorize-stages.mlir` | 迴圈交換、reduction、softmax 三階段 |
| `scalable-vectorize-2d.mlir` | 雙軸折疊、row-wise softmax |
| `scalable-vectorize-refused.mlir` | 必須完整拒絕的 kernel |
| `test_scalable_vectorize_tripcount.py` | 8 個窮舉測試 |

**全套 63 PASS / 0 FAIL**（`test/TritonCPU` / `test/Analysis` / `test/Triton`）。

FileCheck harness 本身用 **mutation test** 驗過：故意改壞一條 CHECK，確認變 FAIL。
（做這件事是因為第一次跑測試時 `FileCheck` 不在 PATH 上，卻回報全 PASS。）

拒絕案例值得單獨提：`refused` 檔裡原本有個「2D 一律拒絕」的案例，做完 2D 後它
過時了。**沒有刪掉了事，而是換成 transposed access（內軸不是連續軸）** ——
因為 rank 從來不是判準，contiguity 才是，換過的案例守的是正確的性質。

---

# 9. 預期會被問的問題

## 9.1 「為什麼不直接把 Triton 降成純量迴圈，讓 LLVM 的 LoopVectorize 處理？」

懂 LLVM 的人一定會問這一題。答案有三層。

**(a) 那條路一樣要我們實作。** Triton-CPU 沒有「降成純量迴圈」的路徑，跟沒有
strip-mining 路徑是同一件事。它不是免費的替代品，是另一份等量的工程。

**(b) 那條路不保證 VLEN-agnostic。** LLVM 的 scalable vectorization 是
**cost model 決定**的，不是保證：

```
--scalable-vectorization=on
    Scalable vectorization is available and favored when the cost is inconclusive.
```

「cost 不明確時才偏好」—— 一旦 cost model 判定定寬划算，就會產生定寬碼，
VLEN 可攜性當場消失。本工作的 scalable 是**建構上保證**的：型別在 pass 裡就是
`vector<[K]xT>`，沒有給 cost model 反悔的餘地。**而 VLEN 可攜性正是整件事的目的。**

**(c) 最重要：那條路一樣躲不掉 mask 折疊。**

| 走法 | 不折疊 | 折疊 |
|---|---|---|
| 降成純量迴圈交給 LLVM | 806 cycles | 426 cycles |

§2.2 那整套量測就是在這條假想路線上做的（用 C 當代理）。結論是：**不管選哪條路，
折疊都得自己做，因為 LLVM 結構上補不回來。** 所以本工作的核心不依賴實作路線的選擇。

換句話說，這個問題的存在反而**加強**了論點：折疊是路線無關的必要條件。

## 9.2 「1.5–3.7x 是不是只是因為 upstream 特別差？」

部分是 —— upstream 在 RVV 上確實是病態情況（把 2048 個元素攤成一條指令）。
所以量測刻意加了第三欄（只做 strip-mining、不折疊），它同樣消除了 upstream 的
病態行為（spill 全部歸零），**但速度只跟 upstream 打平**。

折疊 vs 這個已經健康的基準線的純增益：1.88–4.25x。**這一欄才是真正該看的數字**，
它已經扣掉了「upstream 很差」這個因素。

## 9.3 「為什麼不用真的硬體/模擬器驗證？」

沒有藉口，這是真缺口，見 §7.3。能做的部分（折疊算術的窮舉證明）做了，而且抓到
一個真 bug；不能做的部分不宣稱。

## 9.4 「覆蓋率只有 16/40，是不是太少？」

是少，而且我們知道天花板在哪：剩下 24 個裡有 **16 個需要 `tl.dot`**，那要 matmul
micro-kernel，跟 strip-mining 是不同的技術。**把 `tl.dot` 那一類排除後，
16/24 = 67%。** 兩個數字都該報。

---

# 10. 已知缺口

| 缺口 | 影響 | 性質 |
|---|---|---|
| **執行期數值驗證是零** | 無法宣稱「跑起來是對的」 | 環境（需 QEMU ≥ 7） |
| **`tl.dot`** | 擋 16/40 | **天花板**：需要 matmul micro-kernel，本方法碰不到 |
| scan / histogram / argmax | 少數 kernel | cross-lane；MLIR `vector.shuffle` 明文不支援 scalable vector，需要 `vslideup.vx` 那條線，獨立工作 |
| 含 store 的 kernel 迴圈 | 擋 13/40 的一部分 | 迴圈交換會重排跨 lane 記憶體效應，需要本 pass 沒有的相依性證明 |
| **RVV 沒有向量數學函式庫** | softmax 效能數字無意義 | 既有缺口，與本工作無關 |

最後一項值得展開：`compiler.py` 的 `add_math_to_vec_lib` 特徵集只有
`{neon, sse, avx}` 和 `{avx512f}`，**沒有 RVV**。所以 `math.exp` 在 scalable vector
上被**逐 lane 純量化**：

```asm
vslidedown.vx	v8, v10, s6     ; 取出第 i 個 lane
vfmv.f.s	fa0, v8
call	expf                    ; 純量呼叫
vslideup.vx	v10, v8, s6     ; 塞回去
;; 每個元素一次，還帶 spill
```

SLEEF 上游有 RVV 支援，補上是獨立工作。**因此本文所有效能量測都用不含
transcendental 的 kernel**，softmax 只報結構正確性。

---

# 11. 環境

| 用途 | 路徑 |
|---|---|
| 建置 | `/tmp/triton-cpu-exact-build`（ninja: `/local/clarence/miniconda3/bin/ninja`）|
| RISC-V codegen | `/local/clarence/llvm-upstream-build`（LLVM 24，`X86;RISCV`）|
| C 前端 | `/local/clarence/llvm.21.x/.../clang-21`（只有 x86 backend，但 `-emit-llvm` 可產 riscv64 IR）|
| `llvm-mca` | `/local/clarence/llvm.19.1.0-rc3/.../riscv-build/bin/llvm-mca` |
| upstream 對照 | `/local/clarence/triton-cpu-upstream`（base `8261cd063`）|

`llvm-mca` 版本比 codegen 舊，**只當相對比較用**；靜態指令數與 spill 次數是
獨立於排程模型的證據，兩者一致才下結論。
