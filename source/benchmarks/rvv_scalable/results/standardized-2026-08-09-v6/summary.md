# Standardized RVV scalable-vector results

Generated: 2026-08-09T09:22:15.216533+00:00

`modeled cycles` is llvm-mca Block RThroughput for a dynamically expanded
trace representing one complete logical unit. It is a model, not runtime.
Spills and reloads are counted separately from LLVM's assembly comments.

| case | upstream cycles | strip-only cycles | folded cycles | fold vs strip | folded vs upstream | upstream dynamic vector spills/reloads | folded dynamic vector spills/reloads |
|---|---:|---:|---:|---:|---:|---:|---:|
| masked_add_b64 | 42.0 | 50.0 | 32.0 | 1.56x | 1.31x | 3/3 | 0/0 |
| masked_add_b128 | 116.0 | 98.0 | 64.0 | 1.53x | 1.81x | 10/10 | 0/0 |
| masked_add_b256 | 249.0 | 194.0 | 128.0 | 1.52x | 1.95x | 22/23 | 0/0 |
| masked_add_b1024 | 1088.0 | 770.0 | 512.0 | 1.50x | 2.12x | 94/142 | 0/0 |
| saxpy_b256 | 242.0 | 258.0 | 128.0 | 2.02x | 1.89x | 16/16 | 0/0 |
| sum_b256 | 640.0 | 197.0 | 85.8 | 2.30x | 7.46x | 12/12 | 0/0 |
| streaming_b256_k1 | 328.0 | 258.0 | 156.0 | 1.65x | 2.10x | 35/40 | 0/0 |
| add2d_8x256 | 2157.0 | 1286.0 | 1024.0 | 1.26x | 2.11x | 197/251 | 0/0 |

The 2-D case includes both eight row iterations and 32 column-strip
iterations per row. This corrects the earlier normalization that counted
only the column strips for the scalable variants.

## VLEN code-generation matrix (BLOCK=1024)

Hashes cover canonical machine instructions only; ELF attributes and
local basic-block numbers are excluded.

| variant | zvl128b | zvl256b | zvl512b | zvl1024b | distinct streams |
|---|---:|---:|---:|---:|---:|
| upstream | 1908 | 881 | 401 | 226 | 4 |
| folded | 30 | 30 | 30 | 30 | 1 |
