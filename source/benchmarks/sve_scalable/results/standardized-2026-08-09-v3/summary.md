# Standardized Arm SVE scalable-vector results

Generated: 2026-08-09T11:45:13.014412+00:00

`modeled cycles` is llvm-mca Block RThroughput for a dynamically expanded
trace representing one complete logical unit. It is a model, not runtime.
Spills and reloads are counted separately from LLVM's assembly comments.

| case | strip-only cycles | folded cycles | fold vs strip | folded dynamic vector spills/reloads |
|---|---:|---:|---:|---:|
| masked_add_b64 | 44.0 | 17.0 | 2.59x | 0/0 |
| masked_add_b128 | 84.0 | 33.0 | 2.55x | 0/0 |
| masked_add_b256 | 164.0 | 65.0 | 2.52x | 0/0 |
| masked_add_b1024 | 644.0 | 257.0 | 2.51x | 0/0 |
| saxpy_b256 | 164.0 | 65.0 | 2.52x | 0/0 |
| sum_b256 | 164.0 | 66.0 | 2.48x | 0/0 |
| streaming_b256_k1 | 164.0 | 82.1 | 2.00x | 0/0 |
| add2d_8x256 | 1556.0 | 513.0 | 3.03x | 0/0 |

The 2-D case includes both eight row iterations and 32 column-strip
iterations per row. This corrects the earlier normalization that counted
only the column strips for the scalable variants.

Fixed-width upstream is excluded from SVE modeled cycles because
masked block accesses expand into a large per-lane control-flow graph
whose hot path cannot be reconstructed reliably from branch shape.
Strip-only versus folded is the controlled comparison: both sides
have explicit natural loops and differ only in prefix-mask folding.
