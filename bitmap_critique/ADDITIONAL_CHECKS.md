# Additional checks and extensions

This note records three focused extensions to *Bitmap Index Design and Evaluation*. These checks test how unused representable values affect the scan estimate, whether the recommended knee fits a practical storage budget, and how equality encoding compares after compression.

The corresponding Python generators are in [`sim/`](sim/). With Python 3, NumPy, and Matplotlib installed, run `bash bitmap_critique/run_additional_checks.sh` from the repository root to regenerate the data and these three figures.

## 1. Equation (4) with unused representable values

When the product of component bases exceeds the attribute cardinality, some digit combinations cannot occur. Equation (4) assumes a uniform distribution over representable digit values, so its expected scan count can differ from an exact enumeration over the actual values.

At `C = 1000`, the largest observed difference in this check was approximately `0.496` bitmap scans. The equation is therefore a useful estimate when representable capacity is close to `C`, but it can overestimate scans when there is substantial excess capacity.

![Equation (4) estimate compared with exact scan counts](plots/fig5_equation4_error.png)

## 2. Knee index under a fixed storage budget

The paper's two-component knee is selected by its relative space/time trade-off. Its absolute storage cost can exceed a practical budget: the estimate is about `6.24×` the base data size at `C = 10,000` and `62.47×` at `C = 1,000,000`.

With a storage cap of `4×` the base data size, the fastest fitting design uses three components at `C = 10,000` and four at `C = 1,000,000`. The preferred component count therefore depends on the available storage budget.

![Knee index size and best component count under a four-times storage budget](plots/fig4_knee_size_and_budget.png)

## 3. Equality encoding and compression

We extended the compression comparison to include equality encoded indexes. For approximately six million records and `C = 50`, zlib compressed the one-component equality index to `7.76 MB`; the uncompressed two-component range index was `9.75 MB`. Compressing the two-component range index at the component level reduced it to `5.73 MB`.

In a separate simulation with `200,000` records and `C = 2406`, decomposition plus component-level compression reduced storage to approximately `0.585 MB`, compared with `60.125 MB` for an uncompressed single-component index. These results show that storage depends on encoding, decomposition, and compression method. They compare storage only; they do not establish query-time performance for the compressed layouts.

![Equality encoding, decomposition, and compression comparison](plots/fig7_zlib_replication.png)
