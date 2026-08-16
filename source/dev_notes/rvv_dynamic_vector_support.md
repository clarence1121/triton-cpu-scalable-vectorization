> **歷史記錄。** 這份描述的是最初的 PoC（認固定語法鏈的 matcher），該實作
> **已被刪除**，由 `triton-cpu-scalable-vectorize` 取代。全景見 `README.md`，
> 現行設計見 `scalable_vectorize_pass.md`。保留本檔是為了記錄當時踩過的坑。

# Triton-CPU 動態 RVV（VLEN-agnostic scalable vector）支援

日期：2026-08-07　基底 commit：`a00d6c44e`（未 commit，工作區狀態）
相關前置筆記：`dev_notes/rvv_masked_add.md`（簡版）

> **2026-08-07 更新**：現在有兩條 lowering 路徑。預設是新的 **VP/AVL fast
> path**（第 2b、10 節），原本的 mask-based 實作保留為 fallback。第 2a 節描述
> 的是 fallback；第 3 節「為什麼是 contiguous masked load/store」對兩條路徑都
> 成立。量測數據在第 10 節。

---

## 1. 問題：Triton-CPU 的 BLOCK 是編譯期常數，RVV 的向量長度是執行期決定的

Triton 的程式模型把 `BLOCK` 寫死成 `tl.constexpr`，前端一路到 TTIR 都是
`tensor<BLOCKxf32>` 這種**靜態形狀**。Triton-CPU 既有的 lowering 路徑
（`ScalarizeUsingForOp` → `ConvertMemoryOps` → `vector` dialect）也全部假設
固定寬度向量，最後 `add_vector_to_llvmir` 還硬寫 `opts.x86 = true`。

RVV 相反：實際向量長度 `VLEN` 由硬體決定，編譯期不可知。要產出
VLEN-agnostic 的程式碼，必須走 MLIR 的 **scalable vector**
（`vector<[K]xf32]` → LLVM `<vscale x K x float>` → `vsetvli`）。

兩者的落差就是這次要補的：**在靜態 BLOCK 的框架內，產生執行期長度不定的向量迴圈**。

## 2. 核心作法：以 BLOCK 為界的 strip-mining

作法不是去改 Triton 的程式模型（那太大），而是在 `ConvertMemoryOps` 裡
把整條 pattern 換成一個 **strip-mined scf.for**：

```
scf.for local = 0 to BLOCK step (K * vector.vscale)
```

- 上界仍是編譯期的 `BLOCK`，所以 **program id 的語意完全不變**：
  第 pid 個 program 依然只負責 `[pid*BLOCK, pid*BLOCK + BLOCK)`。
- 步長是**執行期**值 `K * vscale`，這就是動態的來源。
- 每次迭代處理 `vector<[K]xf32>`，即 `K * vscale` 個 f32。

關鍵在於：`vscale` 可能很大（例如 VLEN=1024 時 `[4]xf32` 一次就是 32 個元素），
迴圈可能一次就超出 BLOCK。因此**mask 必須是兩個條件的交集**：

```mlir
blockMask  = (local + lane) <u BLOCK        // 不得溢出本 program 的區段
globalMask = (block_base + local + lane) <s n   // 原 kernel 的 mask，保留原本的 slt/ult
mask       = blockMask AND globalMask
```

`blockMask` 是新加的，`globalMask` 是原 kernel 的 `offsets < n` 直接轉寫（**沿用原本的
signed/unsigned predicate**，不能一律當成 signed）。有了這兩個 mask，對任意執行期
`vscale` 都成立：迴圈起點是 `0, W, 2W, ...` 且只取 `< BLOCK` 的起點，
相鄰 program id 不會互相踩踏，超出 BLOCK 或 n 的 lane 一律 inactive。

## 3. 為什麼是 contiguous masked load/store，不是 gather/scatter

`vector.step` 只用來**建索引與 mask**，不拿去餵 `tt.addptr` 做 per-lane 位址。
實際記憶體存取的作法是：把三個 scalar base pointer 各自 shift 到當前 chunk
（`base + block_base + local`），轉成靜態 `memref<BLOCKxf32>`，然後在 index 0 發出

- `vector.maskedload` × 2
- `arith.addf`
- `vector.maskedstore` × 1

所以最後降到 RVV 是 `vle32.v` / `vfadd.vv` / `vse32.v`，**不會退化成
indexed load/store（gather/scatter）**。這點是效能上最重要的取捨——如果讓
`vector.step` 流進位址計算，pattern 會被既有的 gather/scatter 路徑接手，
在 RVV 上是災難級的慢。

## 4. 為什麼掛在 `tt.store` 上，且要在 dialect conversion 之前跑

Pattern 是 `RvvScalableAddConversion : OpRewritePattern<triton::StoreOp>`，
`benefit = 2`（高於一般的 `MemoryOpConversion`）。兩個設計理由：

1. **`tt.store` 是唯一的融合錨點**。整條 `make_range → 兩個 masked load → addf →
   masked store` 必須一起看到才能改寫；只有從 store 往回走才拿得到全部節點。
   時機也是刻意選在 `ConvertMemoryOps` 入口——此時 `ScalarizeUsingForOp`
   還沒把這些節點拆掉，pattern 仍然完整可見。

2. **必須用 `applyPatternsGreedily` 先跑一輪，不能混進 dialect conversion**。
   這個 rewrite 會一次 erase 掉整條鏈（store + add + 兩個 load），
   而不只是它自己的 root。如果丟進 conversion driver 的 pattern set，
   driver 的 worklist 會殘留被別的 root rewrite 拆掉的 op，導致 use-after-free。
   所以程式碼裡是先跑一個獨立的 greedy pass，再進 `applyPartialConversion`。

matcher 的守衛條件相當嚴（都在 `matchAndRewrite` 開頭）：
rank 1、f32、兩個 load 的 mask 必須**同一個 SSA value**、`other` 必須是 zero splat、
三者都 `hasOneUse()`、`make_range` 必須是 `[0, BLOCK)`、
`block_base` 必須確實是 `program_id(0) * BLOCK`。任一不符就 bail out，
退回原本的路徑。

## 5. 跨目標編譯的管線改動（這部分其實是通用的，不只 RVV）

原本 Triton-CPU 只能編 host native，這次順手打通了 cross-target：

| 檔案 | 改動 |
|---|---|
| `python/src/llvm.cc` | 新增 `set_target(mod, triple, cpu, features)`，取代只能用 host 的 `set_host_target` |
| `third_party/cpu/backend/compiler.py` | `CPUOptions` 新增 `target_triple` / `target_cpu` / `target_features` / `rvv_scalable_min_elements`；`make_asm` 走 `translate_to_asm` |
| `third_party/cpu/triton_cpu.cc` | `add_vector_to_llvmir` 多一個 `x86` 參數（預設 `true` 保持相容） |
| `Passes.td` / `Passes.h` | `ConvertMemoryOps` 新增 `rvv-scalable-min-elements` option（預設 0 = 關閉），並加上 `scf` 到 dependentDialects |

兩個相容性上的要點：

- **`opts.x86 = true` 是個地雷**。原本寫死，scalable vector 絕對不能走
  x86-specific 的 Vector-to-LLVM lowering。現在依 `target_triple` 判斷
  （空字串或 `x86`/`i386` 才給 true），**空 triple 一律保留原本 native 行為**，
  所以既有使用者零影響。
- 選項有互鎖檢查：`rvv_scalable_min_elements` 非零時，
  必須同時滿足 `target_triple.startswith("riscv")` 且 `target_features` 含 `+v`，
  否則直接 `ValueError`。避免在 x86 上誤開產出無效 IR。

用法：

```python
triton.compile(kernel,
               target_triple="riscv64-unknown-linux-gnu",
               target_features="+v",
               rvv_scalable_min_elements=4)
```

## 6. 驗證狀態

已通過：

- `ninja TritonToTritonCPU` 建置通過；兩個 binding TU 對 pinned LLVM headers 直接編譯通過。
- `pytest python/test/unit/cpu/test_rvv_scalable_add.py`：1 passed。
- `test/TritonCPU/rvv-scalable-masked-add-from-ttir.mlir` 三個 FileCheck 層級全過
  （TTIR 層 / ConvertMemoryOps 後的 vector 層 / 完整降到 LLVM dialect 層）。
  含 `CHECK-NOT: arith.addf {{.*}} : f32`，確保沒有退回 scalar。
- 既有 scalable-vector 測試與「option 關閉時」的 memory-conversion regression 都過。
- 產出的 LLVM IR（`/tmp/rvv-scalable-masked-add.ll`）含 `<vscale x 4 x float>`、
  `llvm.vscale`、scalable masked load/store。
- 用 LLVM 21.1.8 的 `llc`（`/local/clarence/llvm.21.x/.../x86-build/bin/llc`）
  產出 `/tmp/rvv-scalable-masked-add.s`，確認含 `vsetvli`、`vle32.v`、
  `vfadd.vv`、`vse32.v`。

**尚未驗證（重要）**：

- **沒有跑過真的執行結果**。機器上沒裝 RVV emulator（qemu-user 或 spike），
  正確性目前只有 IR/asm 層級的靜態論證，沒有數值比對。
- Triton 打包的 LLVM 沒有編 RISC-V target，所以 asm 驗證是借外部 LLVM 21.1.8 做的；
  要在 Triton 內走完整條 pipeline，得用 `LLVM_TARGETS_TO_BUILD` 含 `RISCV` 的 build。
- Cross-target 的 asm 無法連進 Triton host 的 `.so` launcher，目前只是 asm artifact。
- **沒有任何效能數字**。連 vs. 純量或 vs. 固定寬度向量的比較都還沒有。

## 7. 適用範圍與限制

目前只支援**唯一一種** pattern：canonical、contiguous、zero-padded、f32、
masked `load + load + addf + store`。以下全部不在範圍內：

- 其他 dtype（f16/bf16/i32…）、其他 elementwise op、多個 op 組成的鏈
- rank ≥ 2、非 contiguous、transpose
- matmul / reduction
- 非 zero 的 `other`、兩個 load 用不同 mask
- tail handling 以外的 loop 結構變化

換句話說，這是一支 **proof-of-concept 的 pattern matcher**，不是通用的
scalable-vector lowering。它證明的是「Triton 靜態 BLOCK 的模型可以在
不改前端語意的前提下，降到 VLEN-agnostic 的 RVV 迴圈」這件事可行。

## 8. 下一步（依重要性排序）

1. **弄一個 RVV 執行環境**（qemu-user + RVV，或 spike）。在有數值驗證之前，
   這份實作的正確性論證只是紙上談兵。這是唯一的 hard blocker。
2. **把 matcher 一般化**。現在的作法是「認出整條鏈再整條換掉」，
   這條路擴展性很差——每多一種 op 就要多一個 matcher。
   正確的方向應該是讓 elementwise lowering 本身能產生 scalable 向量型別，
   把 strip-mining 提成一個獨立的 pass，而不是綁在 `ConvertMemoryOps` 裡。
3. **量效能**。特別要看兩件事：(a) `blockMask` 這個額外的 compare+and
   在小 BLOCK 時的 overhead；(b) `K` 該怎麼選——目前是使用者傳的固定值，
   沒有任何 cost model（這跟 memory 裡其他幾個 Triton 專案的老問題同一種味道：
   *有 knob 沒 model*）。
4. 讓 Triton 的 LLVM build 帶 RISC-V target，才能端到端跑完 `make_asm`。

## 9. 檔案索引

實作：
- `third_party/cpu/lib/TritonToTritonCPU/ConvertMemoryOps.cpp` — `RvvScalableAddConversion`（+232 行，主體）
- `third_party/cpu/backend/compiler.py` — target 選項與 gating
- `python/src/llvm.cc` — `set_target`
- `third_party/cpu/triton_cpu.cc` — pass binding、`x86` 參數
- `third_party/cpu/include/TritonToTritonCPU/Passes.{h,td}`

測試與說明文件：
- `test/TritonCPU/rvv-scalable-masked-add-from-ttir.mlir` — 三層 FileCheck 主測試
- `test/TritonCPU/rvv-scalable-vector.mlir` / `.md` — 最小 building block（vector dialect 起步）
- `test/TritonCPU/rvv-scalable-masked-add.md` — 完整 lowering 流程說明
- `python/test/unit/cpu/test_rvv_scalable_add.py` — 綁定 TTIR 來源與真實 kernel

---

# 10. VP/AVL fast path（2026-08-07 新增，現為預設）

## 10.1 動機：量測發現 mask 路徑在對抗自己的硬體

用 upstream 預設路徑（`rvv-scalable-min-elements=0`）當 baseline 做對照，在
VLEN=128、`-O3` 下實測靜態指令數：

| BLOCK | baseline | 其中 spill/reload |
|---|---|---|
| 16 | 16 | 0 |
| 256 | 787 | 69 |
| 1024 | 3463 | 269 |
| 4096 | 15599 | 1131 |

baseline 沒有迴圈，完全展開。BLOCK=1024 時 `<1024 x float>` 是 4KB 的 SSA
值，而 VLEN=128 的 RVV 暫存器檔只有 32 × 16 = 512 bytes，**差 8 倍**，
LLVM 只能往堆疊倒。3463 條裡真正做事的只有 128 條（64 `vle32.v` +
32 `vfadd.vv` + 32 `vse32.v`），**3.7%**；其餘幾乎都是 spill 與 spill 位址運算
（RVV 堆疊 offset 是 `vlenb` 的倍數、執行期才知道，每次存取要 `csrr` + 一串
shift/add）。

這跟 Triton GPU 那邊的 layout register-budget 問題是同一種失效模式：
BLOCK 這個使用者旋鈕被暫存器檔大小綁架。

但 mask 路徑自己也有問題。掃 K（= 選 LMUL，因為
`<vscale x K x f32>` 的位寬是 `K/2 × VLEN`）：

| K | LMUL | 迴圈本體 | spill | 每迭代元素 | BLOCK=1024 動態(推算) |
|---|---|---|---|---|---|
| 2 | m1 | 20 | 0 | 4 | 5133 |
| 4 | m2 | 20 | 0 | 8 | 2573 |
| 8 | m4 | 20 | 0 | 16 | 1292 |
| 16 | m8 | 50 | 6 | 32 | 1620 |
| 32 | m8 | 136 | 16 | 64 | 2208 |

**K > 8 對 f32 是結構性壞掉的**：lane 索引向量用 `getIndexType()`（riscv64 上
是 i64），資料是 f32，索引的 LMUL 必須是資料的兩倍。資料到 m8 就是 RVV 天花板，
索引需要不存在的 m16，LLVM 只好拆兩次再拼。

## 10.2 關鍵觀察：兩個 mask 都是 prefix 條件

```
blockMask : local + lane            <  BLOCK   ⟺  lane < BLOCK - local
globalMask: block_base + local + lane <pred> n ⟺  lane < n - block_base - local
```

兩者都只保留開頭一段 lane、關掉之後全部，交集仍是 prefix。**而 prefix 正是
RVV `vl` 能表達的全部** —— 所以兩個 mask 可以完全折進一個純量的 active
element count，一個 mask 暫存器都不用建，也不需要 lane 索引向量（於是 LMUL
天花板也跟著解除）。

換句話說，mask 路徑是在用軟體重新實作 `vsetvli` 本來就免費提供的 tail
handling，還額外付出 i64 索引把 LMUL 卡在 m4 的代價。

## 10.3 實作

- **兩個新 op**（`include/triton/Dialect/TritonCPU/IR/TritonCPUOps.td`）：
  `triton_cpu.vp_load` / `triton_cpu.vp_store`，把 active lane count 當純量
  `$evl` 運算元帶著走。之所以需要新 op 而不能直接發 `llvm.intr.vp.*`：
  `ConvertMemoryOps` 這一層還是 `!tt.ptr`，VP intrinsic 要 `!llvm.ptr`。
- **降階**（`third_party/cpu/lib/TritonCPUToLLVM/MemoryOpToLLVM.cpp`）：
  在已經有 `!llvm.ptr` 的那一層轉成 `LLVM::VPLoadOp`/`VPStoreOp`，mask 補成
  全 true 常數（active 數量已經在 evl 裡）。
- **rewrite**（`ConvertMemoryOps.cpp`）：`emitVpLoop` 把 trip count 外提出迴圈
  `count = (block_base <pred> n) ? min(n - block_base, BLOCK) : 0`
  ——兩次比較都沿用 kernel 自己的 predicate，signed/unsigned 與
  block_base 已越過 n 的 wrap 情形都正確。迴圈內
  `evl = min(count - local, K * vscale)`。
  `emitMaskLoop` 是原本的實作，原封不動保留為 fallback。
- **分流**：`isPrefixMask()` + 新 pass option `rvv-use-vp-fast-path`
  （預設 true，`CPUOptions.rvv_use_vp_fast_path`）。關掉即強制走 fallback，
  同時充當 A/B 對照組。

目前 matcher 只接受 `offsets < n`，所以 `isPrefixMask` 恆真；它的存在是為了
matcher 之後一般化時，非 prefix 的 mask（例如 `offsets % 2 == 0`）能自動退回
fallback 而不是產生錯誤程式碼。

## 10.4 結果（VLEN=128、`-O3`、實測靜態；動態為 trip count 推算）

| BLOCK | baseline | mask fallback K=4 | **VP fast path K=16 (m8)** |
|---|---|---|---|
| 16 | 16 靜態 / 0 spill | 33 / 0 | 32 / 0 |
| 256 | 787 / 69 | 34 / 0 | 32 / 0 |
| 1024 | 3463 / 269 | 34 / 0 | **32 / 0** |
| 4096 | 15599 / 1131 | 34 / 0 | **32 / 0** |

每迭代元素數：mask K=4 是 8，VP K=16 是 **32**。迴圈本體：mask 20 條，
VP 12 條 + latch 4 條 ≈ 16 條。

BLOCK=1024 動態指令數推算：baseline 3463、mask K=4 2573、**VP 約 526**
（≈ 6.6× baseline、4.9× 舊實作）。BLOCK=4096：15599 / 10254 / **約 2062**。

VP 路徑產出的迴圈（`vsetvli` 吃執行期 AVL，無 mask 暫存器、無 spill）：

```asm
.LBB0_3:
        slli     t1, a4, 2
        add      t2, a0, t1
        vsetvli  zero, t0, e32, m8, ta, ma
        vle32.v  v8, (t2)
        add      t0, a1, t1
        vle32.v  v16, (t0)
        ...
        vfadd.vv v8, v8, v16
        vse32.v  v8, (t1)
```

## 10.5 驗證

- `ninja triton-opt`：通過。
- `test/TritonCPU/rvv-scalable-masked-add-from-ttir.mlir` 擴成 **5 個 FileCheck
  層級**：TTIR / VP（新預設）/ MASK（fallback）/ LLVM（vp intrinsic）/
  MASKLLVM（masked intrinsic），全過。
- `test/TritonCPU` 全目錄 36 條 RUN line：**36 PASS / 0 FAIL**。
- mask fallback 的輸出與改動前**位元級一致**（原有 CHECK 未經修改即通過）。
- RISC-V 組語經 LLVM 21.1.8 `llc` 驗證含 `vsetvli` + `vle32.v`/`vfadd.vv`/
  `vse32.v`，零 spill。

## 10.6 仍未解決

- **依舊沒有執行期數值驗證**（無 RVV emulator）。動態指令數全是推算，不是實測。
  這仍是唯一的 hard blocker，且新路徑的 evl 邊界計算（尤其 `count = 0` 與
  wrap 情形）正是最需要真實執行驗證的部分。
- `K` 是顯式旋鈕，**預設 4**（`RVV_DEFAULT_MIN_ELEMENTS`），等於 LLVM 的
  `-riscv-v-register-bit-width-lmul=2`。開關與調參已拆開：`rvv_scalable`（bool）
  控制啟用，`rvv_scalable_min_elements`（0 = 用預設）控制 K。
  **刻意不自動推到最大**：動態指令數對 LMUL 單調遞減（m8 是 526、m2 是 2062，
  4 倍），但那是代理指標的缺陷而非真實結論——m8 的指令佔用向量單元 8 倍時間，
  在這個記憶體受限的 kernel 上更難讓 load 與 add 重疊，而指令數對此完全盲目。
  任何單調指標的最佳解都落在邊界，通常代表指標不完整。LMUL 的選擇要等真實
  cycle 數據才有意義；在那之前沿用 LLVM 經過硬體驗證的預設值。
- `arith.minui` 被 LLVM 展成分支（latch 多 3–4 條）。改用
  `llvm.experimental.get.vector.length` 可讓 `vsetvli` 自己做 min，手寫版實測
  可到 14 條本體。
- 潛伏 bug：`--triton-cpu-scalarize` 跑在本 pass **之後**會 assertion crash
  （`cast<TensorType>` 拿到 VectorType）。真實 pipeline 順序相反所以摸不到。
- 工具鏈：Triton 打包的 LLVM 比外部 21.1.8 新，`masked.load` 簽章（3-arg vs
  4-arg）與 `nocreateundeforpoison` 屬性不相容，跨驗證需要 IR 降級腳本。


---

# 11. 收尾（2026-08-07）

## 11.1 開關與調參拆開

原本 `rvv_scalable_min_elements` 一個參數同時扮演「開關」（0 = 關）與「調參」，
使用者為了啟用功能必須先猜一個數字。現在拆成：

- `CPUOptions.rvv_scalable: bool = False` —— 啟用與否，並在此檢查
  `target_triple` / `+v`
- `CPUOptions.rvv_scalable_min_elements: int = 0` —— K，0 表示用預設
- `RVV_DEFAULT_MIN_ELEMENTS = 4`（f32 → LMUL=2）

MLIR pass 的選項語意未變（`rvv-scalable-min-elements=0` 仍表示關閉），所以既有
的 RUN line 與 `triton-opt` 命令列不受影響。

預設之所以是 4 而不是量測上最省指令的 16：指令數對 LMUL 單調遞減，但它看不見
寬暫存器群組較長的佔用時間，而這個 kernel 是記憶體受限的。在沒有真實 cycle
數據以前，沿用 LLVM 經硬體驗證的預設值。

## 11.2 分支式 `min` 是目標選項問題，不是設計問題

`arith.minui` 在 base RV64 上展開成分支，因為 RV64I 沒有純量 min 指令。
加上 `+zbb`（RVA22/RVA23 profile 的基線，任何現代 RVV 核心都有）即可：

| target features | 靜態 | 分支數 | `minu` |
|---|---|---|---|
| `+v,+zvl128b` | 32 | 5 | 0 |
| `+v,+zvl128b,+zbb` | **28** | **2** | 1 |

所以**不需要**為了這件事引入 `llvm.experimental.get.vector.length`（MLIR 的
LLVM dialect 目前也沒有這個 op，要用得再加一個 TritonCPU op）。編譯時帶
`+zbb` 即可。

## 11.3 `AxisInfo` 對向量型別的 crash（已修）

`--triton-cpu-scalarize` 跑在本 pass **之後**會 assertion crash。原因不在 CPU 的
scalarize pass，而在共用的 `lib/Analysis/AxisInfo.cpp:210`：

```cpp
TensorType ty = cast<TensorType>(splatAttr.getType());   // 改前
ShapedType ty = cast<ShapedType>(splatAttr.getType());   // 改後
```

mask fallback 產生的 `vector.broadcast` 會被摺疊成 `vector<[K]xindex>` 的 splat
常數，而 `ConstantOpAxisInfoVisitor` 只預期 tensor。`getRank()` / `getShape()`
在 `ShapedType` 上意義相同，所以改成 `ShapedType` 是嚴格放寬，GPU 路徑不受影響
（那裡不會出現向量型別）。

只有 mask fallback 會觸發；VP fast path 不產生這種常數，所以碰不到。

驗證：`test/Analysis` 11 PASS、`test/Triton` 12 PASS、`test/TritonCPU` 36 PASS，
全部 0 FAIL。
