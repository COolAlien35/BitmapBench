# Section 10: Effect of buffering on space-time tradeoff

The question in this section is simple: if some bitmaps stay in memory, how many disk scans can we avoid? It also asks which bitmaps should get the available memory first.

Reference: Chan and Ioannidis, *Bitmap Index Design and Evaluation*, Section 10, printed pages 365-366, Equation (5), Theorem 10.1 and Figure 17.

## What was simulated

1. **Space-time tradeoff:** vary the buffer budget from 0 to 6 bitmaps and draw Figure 17-style curves for C = 1000.
2. **Buffer policy comparison:** compare the paper's policy with random bitmap slots and largest-base-first allocation.
3. **Model check:** compare Equation (5) against random bitmap references and cache hits.
4. **Buffer allocation:** show how many slots each component receives as the buffer grows.

These are suitable additions after the Section 9 compression experiment: compression changes the bytes stored, while buffering changes how often those bytes must be read.

## Method

For bases b_1 through b_n, component i stores b_i - 1 bitmaps. If f_i of these are buffered, the hit probability assumed by the paper is f_i / (b_i - 1).

Equation (5) is implemented as:

```text
T = 2 * [n - sum((1 + f_i)/b_i) + ((1 + f_1)/b_1 - 1)/3]
```

T is the expected number of disk bitmap scans per query. The disk index still contains all its bitmaps; buffering adds a memory copy rather than reducing disk storage.

The saving per additional buffer slot is 4/(3*b_1) for the lowest-order component and 2/b_i for every other component. Filling slots in descending order of this saving implements Theorem 10.1. This detail means simply sorting all components by base size is not always correct.

The fixed example uses bases `[10, 5, 20]`, low-order first, with capacity 1000 and 32 bitmaps. In the paper's high-order-first notation this is `<20, 5, 10>`. The policy fills the base-5 component, then base-10, then base-20.

For the tradeoff graph, the program searches 21,324 designs with product between 1000 and 2000, at most 10 components and at most 200 stored bitmaps. Every distinct choice of lowest-order base is checked. It keeps the nondominated points within this set. This is a bounded recreation of Figure 17, not a claim to reproduce every point of the original figure or the unrestricted global frontier. Lines connect discrete designs as a visual guide.

For the model check, each buffer size uses 100,000 synthetic queries with seed 42. The operator mix is 2/3 range and 1/3 equality, corresponding to equally likely six comparison operators. Digits are uniform over their component domains. The program samples reference counts and independent hits with the paper's hit probability. The error bars are pointwise approximate 95% confidence intervals, and are small at this sample size.

## Results

For the fixed index:

| Buffered bitmaps | Paper policy | Random slots, expected | Largest base first |
|---:|---:|---:|---:|
| 0 | 4.700 | 4.700 | 4.700 |
| 4 | 3.100 | 4.113 | 4.300 |
| 8 | 2.567 | 3.525 | 3.900 |
| 12 | 2.033 | 2.938 | 3.500 |
| 32 | 0.000 | 0.000 | 0.000 |

All entries are scans per query. With 8 buffer slots, the paper's policy reduces the scan count by about 45.4% compared with no buffering. It uses the same amount of memory as the other two policies.

The tradeoff curves move downward as more buffer slots become available. This means a given disk index can need fewer disk scans when more of its bitmaps stay in memory.

The maximum absolute difference between the random simulation and Equation (5) was 0.003870 scans per query. The allocation policy also passed 654 comparisons against exhaustive allocation search for ordered base tuples of length 1-3 with bases 2-5, across every possible buffer budget.

## Plots and data

| Plot | What to explain |
|---|---|
| [Space-time curves](results/space_time_tradeoff.png) | More buffering improves the space-query-cost tradeoff. |
| [Policy comparison](results/buffer_policy_comparison.png) | Where memory is allocated matters, even with the same buffer size. |
| [Model vs simulation](results/model_vs_simulation.png) | Random scan counts agree closely with Equation (5) under its assumptions. |
| [Component allocation](results/buffer_allocation.png) | Higher-saving components receive memory first. |

Each plot has a CSV file in `results/`; the run settings and check counts are saved in `results/run_summary.txt`.

## Run

Dependencies: Python 3, NumPy and Matplotlib.

From the repository root:

```bash
python3 code/buffering_section10/code/buffering_simulation.py
```

For a different sample size or seed:

```bash
python3 code/buffering_section10/code/buffering_simulation.py --queries 200000 --seed 7
```

## Limits and possible extensions

This simulation counts disk scans. It does not measure disk read time, CPU bitmap operations, cache replacement, or actual query evaluation. Zero disk scans means all required bitmaps are resident; processing the query still takes time. The policy and model check include the fully buffered endpoint for illustration, while the tradeoff search uses the paper's condition m < Space(I).

The random reference experiment checks the analytical model under its assumptions. It is not an independent physical bitmap benchmark, and does not establish how well the uniform-hit model fits a real database. When the product of the bases exceeds C, uniformly sampled component digits also include unused codes; this is consistent with the analytical approximation rather than an exact workload on only values 0 through C-1.

Two further Section 10 experiments would be to check the time-optimal design in Theorem 10.2 and study the approximate knee near m+2 components. They are not tested by these four plots. A skewed-query workload would also help show when a frequency-based buffering policy can improve on the uniform-workload policy.
