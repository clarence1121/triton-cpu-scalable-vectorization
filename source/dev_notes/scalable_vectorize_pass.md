# `triton-cpu-scalable-vectorize`：以分析驅動的 VLEN-agnostic strip-mining

> **量測更新（2026-08-09）**：本檔後段的舊 cycles 表已由
> `dev_notes/benchmark_standardization.md` 取代。舊流程混合 whole-function 與
> loop-body 單位，2D scalable 數字並漏掉 8 個 row iterations；設計敘述仍有效，
> 效能結論請只引用標準化結果。

取代原本的 `RvvScalableAddConversion`（已刪除）。舊版是認一條固定語法鏈的
matcher（`splat(pid*BLOCK) + make_range` → 兩個 masked load → `addf` →
masked store），換任何寫法就失效。新版沒有任何 kernel 形狀比對。

## 一句話

> Triton 的 `mask = offs < n` 是編譯期可證的**單調前綴**。降成迴圈後這個事實
> 消失，而 LLVM 既沒有機制恢復它、也不認為有問題可報。這個 pass 在 Triton 層
> 把前綴部分折進迴圈的 trip count（RVV 的 `vsetvli` AVL），證不了的留成 mask。

## 決策來源

| 決定什麼 | 依據 | 不依據 |
|---|---|---|
| 記憶體存取能否用 unit-stride | `AxisInfo` 沿**最內軸**的 contiguity | 指標是怎麼算出來的 |
| 算術怎麼轉 | `OpTrait::Elementwise` | op 的具體種類 |
| mask conjunct 折進**哪個軸**的迴圈 | 該軸上 contiguity(lhs)、其餘軸上兩者皆 constancy | 比較式的語法長相 |
| 一個值是不是向量 | 沿最內軸的 constancy | 它從哪個 broadcast 來的 |
| 純量 witness | `ScalarizeInterface`（既有的遞迴 lane-0 切片） | match splat/make_range |

## Mask 的 ∧-分解

每個 mask 攤成合取樹 `m = c₁ ∧ c₂ ∧ …`，逐個分類：

```
count      = min over 可折的 cᵢ:  clamp(upperᵢ - lowerᵢ, 0, BLOCK)   // i64，迴圈外
residual(op) = op 自己的 conjuncts 減去被折掉的
```

每個 memory op 拿到 `(residual, evl)` 兩個參數——正是 LLVM VP intrinsic 的簽名。
全折 → mask 消失；全不折 → count = BLOCK、mask 全留。**兩條路徑是同一條公式的
兩個端點，不是 if/else 分岔。**

關鍵合法性規則：**縮短 trip count 會一次關掉迴圈裡所有 op 的尾端 lane，所以一個
conjunct 只有在守住「每一個」memory op 時才能折。** 實作上這自然落在交集運算裡：
未遮罩的 memory op conjunct 集合為空，交集就變空，自動禁止折疊。

## 三個非顯而易見的正確性點

1. **count 全程 i64。** `limit - base` 在 offset 型別裡會溢位，而且是靜默方向：
   夾擠後變成錯誤的迴圈次數，`scf.for` 跑錯圈數卻不報任何錯。窮舉測試
   （`python/test/unit/cpu/test_scalable_vectorize_tripcount.py`）把位寬縮到 8 bit
   跑遍**全部**輸入證明這件事；同一份測試也釘住「不加寬就會錯」以及錯的確切條件
   （減法溢位，跟 base 正負無關——我第一次刻畫成 `base < 0`，被測試打臉）。
2. **BLOCK 必須是 2 的冪**，否則 `base + lane` 會在 block 中間跨過整數環繞點，
   mask 就不是前綴。Triton 的 dialect verifier（`lib/Dialect/Triton/IR/Traits.cpp`）
   已經強制這件事，連 IR 都建不出來；pass 裡的檢查是 defense in depth，
   不讓正確性靠一個遠處的 invariant 默默撐著。
3. **整數除法/取餘不能無遮罩跑**。部分 strip 的尾端 lane 是越界垃圾，`divsi` 會
   trap。這類 op 直接讓整個 function 退回定寬路徑。

`vp_load`/`vp_store` 的 `mask` 改成 optional operand；`other` 值用 `select` 在
residual mask 上恢復。超過 evl 的 lane 是垃圾但可證不被觀察，因為所有 store 都
被同一個 evl 夾住。

## 直線程式碼以外的兩種結構

**kernel 自己帶的迴圈**（matmul 的 K-loop、streaming softmax 的 column loop）跟
strip 迴圈**交換**：strip 在外、kernel 迴圈在內，tensor 型的 `iter_args` 改成
strip 型別跟著跑。lane 之間互相獨立，所以交換合法。

限制：迴圈內**不能有 store**。交換會重排跨 lane 的記憶體效應，只有 load 安全；
store 需要一份這個 pass 沒有的跨 lane 相依性證明。巢狀迴圈也拒絕。

兩個踩過的坑：
- 迴圈內的**純量 op**（`%row = muli %i, BLOCK`）是透過指標 witness 取用的，不走
  `strip()`，舊迴圈被刪除時會一起消失。必須把它們搬進新的內層迴圈並重接
  induction variable。
- 迴圈內用、迴圈外定義的值（例如 load 和 store 共用的 mask）如果第一次在迴圈
  **內**被 strip 並快取，迴圈外的使用者就不 dominate。必須在建內層迴圈**之前**
  先把這些外部值 strip 好。只有 A/B 控制組會踩到（折疊開啟時 mask 消失了）。

**2D block：只向量化最內軸。** 外軸降成普通純量 `scf.for`（列迴圈），內軸照舊
strip-mine。這讓 mask 折疊自然分軸：`offs_m < M` 沿列是前綴 → 折進**列迴圈**的
trip count；`offs_n < N` 沿行是前綴 → 折成 **evl**。兩者都不會留下 mask 暫存器。

分類規則要求 conjunct 在「目標軸上遞增、在**其他所有軸上平坦**」——少了後半，
那個條件就不是單一軸的性質，折進該軸的迴圈會關掉不該關的 lane。

沿內軸不變的值（`offs_m` 這種）**根本不是向量**：在某一列上它就是一個純量，
廣播進 strip 即可。這由 AxisInfo 的 constancy 判定，`expand_dims`/`broadcast`
依 axis 語意分流（axis=1 → per-row 純量，axis=0 → 內軸向量）。

兩個 trip count 都在列迴圈**之前**算：列數在第 0 列取見證，而內軸的 bound 依
建構就與列無關（分類規則保證它沿列平坦）。第一版把列數放在 `rowIndex` 設定前算，
直接 segfault。

**reduction 切開 stage**。strip-mining 之後一個 block 寬的值不可能跨過 reduction
還活著——前一個 strip 的值早就沒了。所以按 reduction 把計算切成多個 stage，
**每個 stage 一個 strip 迴圈**，後面的 stage 重新載入需要的東西。softmax 因此變成
教科書的三趟演算法（max → exp/sum → divide），三個 strip 迴圈。這不是妥協，是
讓暫存器用量與 BLOCK 無關的唯一辦法。

在 2D 裡 reduction 沿內軸做，結果是**每列一個值**：累加器與 horizontal 步驟都在
列迴圈內，結果是純量，再廣播回 strip。row-wise softmax 因此是每列三趟。

reduction 本身用 strip 迴圈攜帶的**向量累加器**，迴圈後做一次 horizontal
`vector.reduction`。尾端 lane 的處理是關鍵：`vp_load` 在 evl 之後留下未定義值，
store 會用同一個 evl 丟掉它們，但累加器會把垃圾吃進去。新增的
`triton_cpu.vp_merge`（降到 `llvm.intr.vp.merge`）在那些 lane 塞進中性元素，
**不需要建索引向量**——否則就把好不容易消掉的東西加回來了。

## 拒絕的情況（完整留給定寬 pipeline）

gather（最內軸無 contiguity）、scan/histogram/argmax（cross-lane 且沒有 per-strip
形式）、非最內軸的 reduction、整數除法、rank ≥ 3、含 store 或巢狀的 kernel 迴圈、
tensor 型別的 block argument。`analyze()` 回傳 failure 只代表「這個 function 走原路」，不是錯誤。

## 結果

RISC-V rv64gcv、LLVM 24 `llc -O3`、llvm-mca `sifive-p670`、VLEN=128。
`cycles/block` = 同樣做完 BLOCK 個元素所需的週期（定寬版是整個 function，
strip-mined 版是迴圈本體 × 迭代數），所以三者比的是同一份工作量。

**canonical masked add：**

| BLOCK | upstream 靜態指令 / spill / cycles | mask 控制組 | **vp（折疊）** | vs upstream |
|---|---|---|---|---|
| 64 | 65 / 3 / 85 | 20 / 0 / 107 | **12 / 0 / 57** | **1.49x** |
| 128 | 181 / 10 / 166 | 20 / 0 / 187 | **12 / 0 / 89** | **1.87x** |
| 256 | 394 / 22 / 355 | 20 / 0 / 347 | **12 / 0 / 153** | **2.32x** |
| 1024 | 1908 / 104 / 1397 | 20 / 0 / 1307 | **12 / 0 / 537** | **2.60x** |

saxpy（舊 matcher 完全處理不了）BLOCK=256：upstream 326/16/340 → vp 13/0/**157**，**2.17x**。

**reduction 與 kernel 迴圈**（BLOCK=256）：

| kernel | upstream 靜態 / spill / cycles | mask 控制組 | **vp** | vs upstream |
|---|---|---|---|---|
| sum reduction | 216 / 12 / 592 | 17 / 0 / 307 | **10 / 0 / 205** | **2.89x** |
| streaming accumulate（K-loop） | 242 / 13 / 255 | 16 / 0 / 293 | **9 / 0 / 69** | **3.70x** |
| 2D elementwise（8×256） | 3469 / 199 / 295 | 27 / 0 / 362 | **13 / 0 / 153** | **1.93x** |

streaming 的 cycles 是「一個 K 迭代做完全部 BLOCK 個元素」的量，因為 upstream 的
迴圈是 K-loop 而 vp 的內層迴圈每個 K 步要跑 32 個 strip——直接比迴圈本體會比錯。

## 覆蓋率：誠實的數字

對 40 個真實 tutorial kernel 用 `ast` 做結構稽核（regex 版會誤報，別用）。這是
**上限**——稽核只模擬粗結構障礙，pass 另外還要求 contiguity 等。

| 階段 | 通過 | 主要障礙 |
|---|---|---|
| 只有直線 1D | 8/40 | 迴圈 27、2D 23、cross-lane 10 |
| ＋迴圈、reduction | 9/40 | 2D **23**、迴圈 13 |
| **＋2D** | **16/40** | **`tl.dot`/`tl.trans` 16**、含 store 或巢狀的迴圈 13、atomic 1 |

2D 是最後一個能靠 strip-mining 解決的障礙。剩下的 16 個要 `tl.dot`——那需要
matmul micro-kernel，是完全不同的東西，這條線碰不到。**這是本方法的天花板。**

解鎖的包括 `naive_softmax`、`softmax_kernel`、`_layer_norm_bwd_dwdb`、
`_attn_fwd`/`_attn_bwd`（外層部分）、兩個 `gemv_kernel`。

## 測試

- `test/TritonCPU/scalable-vectorize.mlir` — 6 個 kernel × 3 層（TTIR 轉換 / A-B
  控制組 / 降到 LLVM dialect 的 vp intrinsic）
- `test/TritonCPU/scalable-vectorize-stages.mlir` — kernel 迴圈交換、reduction、
  softmax 三階段，各含 A/B 控制組
- `test/TritonCPU/scalable-vectorize-2d.mlir` — 2D elementwise（雙軸折疊）與
  row-wise softmax（per-row reduction），含 A/B 控制組
- `test/TritonCPU/scalable-vectorize-refused.mlir` — 必須完整拒絕的 kernel
- `python/test/unit/cpu/test_scalable_vectorize_tripcount.py` — 8 個窮舉測試
- 全套 **63 PASS / 0 FAIL**（TritonCPU / Analysis / Triton）。FileCheck harness
  本身用 mutation test 驗過會抓錯。

## 還沒做

- **執行期數值驗證仍然是零。** 機器上沒有 RVV emulator；QEMU user-mode 從 7.0
  起支援 RVV 1.0（apt 源只有 6.2，太舊，要自己編）。這是唯一的 hard blocker，
  不是設計問題。
- **`tl.dot`（擋 16/40，天花板）**：需要 matmul micro-kernel，不是 strip-mining
  能處理的東西。這條線到此為止。
- Scan / histogram / argmax：cross-lane 且沒有 per-strip 形式。`vector.shuffle`
  在 MLIR 明文不支援 scalable vector，需要 `vslideup.vx` 那條線，是獨立工作。
- 含 store 的 kernel 迴圈：需要跨 lane 記憶體相依性分析。
- **RVV 沒有向量數學函式庫**：`compiler.py` 的 `add_math_to_vec_lib` 特徵集只有
  `{neon, sse, avx}` 和 `{avx512f}`，沒有 RVV，所以 `math.exp` 在 scalable vector
  上被**逐 lane 純量化**（vslidedown → `call expf` → vslideup，每元素一次還帶
  spill）。這是既有的、與本工作無關的缺口，但它讓 softmax 的效能數字沒有意義，
  所以上面的量測都用不含 transcendental 的 kernel。SLEEF 上游有 RVV 支援。
