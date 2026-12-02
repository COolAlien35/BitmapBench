# BitmapBench — Bitmap Index Design and Evaluation

BitmapBench contains analytical simulations, physical bitmap benchmarks, compression experiments, and ClickHouse investigations based on **“Bitmap Index Design and Evaluation” — Chee-Yong Chan and Yannis E. Ioannidis (SIGMOD 1998)**. The reference paper is included in [paper/bitmap.pdf](paper/bitmap.pdf).

The project studies equality and range encoding, mixed-radix base decomposition, space–time frontiers, knee selection, constrained index design, storage layout, compression, and bitmap buffering. Additional checks examine assumptions in the analytical model. ClickHouse experiments measure explicitly constructed bitmap indexes and investigate native text-index execution.

## Start here

| Resource | Contents |
|---|---|
| [Phase 1 report](PHASE1_SIMULATION_REPORT.md) | Core evaluation algorithms, base sweeps, cost models and global frontiers |
| [Phase 2 report](PHASE2_SIMULATION_REPORT.md) | Extremal indexes, trade-off classes, knee analysis and physical query benchmarks |
| [Additional checks](bitmap_critique/ADDITIONAL_CHECKS.md) | Unused representable values, storage budgets and compressed equality encoding |
| [Section 9: layout and compression](code/phase4_compression_layout/README.md) | Bitmap-, component- and index-level layouts and zlib experiments |
| [Section 10: buffering](code/buffering_section10/README.md) | Buffer allocation policies, Equation (5), plots and validation |
| [Section 11: ClickHouse](code/clickhouse_experiments_section11/README.md) | Local/Cloud benchmarks, SQL, original results, figures and native-index evidence |

The phase reports describe their respective runs. Consult the experiment READMEs, saved data and additional checks for scope and qualifications; results from different workloads and implementations should not be combined into one performance claim.

## Repository layout

```text
BitmapBench/
├── README.md
├── PHASE1_SIMULATION_REPORT.md
├── PHASE2_SIMULATION_REPORT.md
├── paper/bitmap.pdf
├── bitmap_critique/
│   ├── ADDITIONAL_CHECKS.md
│   ├── run_additional_checks.sh
│   ├── sim/                              # Experiment generators and helpers
│   └── plots/                            # Three checked-in extension figures
├── clickhouse_screenshots/                # 49 original Cloud screenshots
└── code/
    ├── bitmap_utils.py                   # Compatibility re-export
    ├── common/bitmap_utils.py            # Shared bitmap engine and measurement helpers
    ├── encoding_comparison_section2/
    ├── range_eval_algorithms_section3_1/
    ├── base_number_sweep_section3_2/
    ├── cost_model_validation_sections4_5/
    ├── global_space_time_frontier_section5/
    ├── extremal_indexes_section6/
    ├── three_class_tradeoff_section7/
    ├── pareto_knee_detection_section7/
    ├── analytical_knee_formula_section7/
    ├── empirical_knee_benchmark_section7/
    ├── time_optimal_constrained_design_section8/
    ├── phase4_compression_layout/         # Section 9
    ├── buffering_section10/
    ├── clickhouse_range_benchmark/        # Section 11, local track
    └── clickhouse_experiments_section11/  # Cloud track, native evidence and combined figures
```

Most simulation directories contain a README, executable scripts under `code/`, and PNG/CSV outputs under `results/`. Section 9's executable is directly inside its experiment directory. The ClickHouse directories also contain SQL, metadata, raw measurements and validation artifacts.

## Experiments by paper section

| Section | Experiment | Coverage and saved artifacts |
|---|---|---|
| 2 | [Encoding comparison](code/encoding_comparison_section2/README.md) | Equality versus range encoding; single/multicomponent indexes; bitmap counts, space, construction time, operations and predicate latency |
| 3.1 | [Range evaluation](code/range_eval_algorithms_section3_1/README.md) | RangeEval versus RangeEval-Opt; operation/scan counts, execution traces and cache-aware studies |
| 3.2 | [Base decomposition sweep](code/base_number_sweep_section3_2/README.md) | Component-count sweeps, analytical scans/operations and measured latency; Figure 8-style plots |
| 4–5 | [Cost-model validation](code/cost_model_validation_sections4_5/README.md) | Analytical and measured storage/query costs, prediction errors and metrics |
| 5 | [Global space–time frontier](code/global_space_time_frontier_section5/README.md) | Candidate enumeration, equality/range comparison under the paper's model, Pareto CSVs and Figure 9-style plots |
| 6 | [Extremal indexes](code/extremal_indexes_section6/README.md) | Space/time endpoints and monotonicity checks; analytical and empirical comparisons |
| 7 | [Three-class trade-off](code/three_class_tradeoff_section7/README.md) | Space-optimal, uniform and time-optimal classes; envelopes and frontier gradients |
| 7 | [Pareto knee detection](code/pareto_knee_detection_section7/README.md) | Left/right gradients, span scaling, knee identification and sensitivity |
| 7 | [Analytical knee formula](code/analytical_knee_formula_section7/README.md) | Formula versus exact search, base components, cardinality sweeps and asymmetry parameter |
| 7 | [Physical knee benchmark](code/empirical_knee_benchmark_section7/README.md) | Measured query latency across selected designs and predicate-specific breakdowns |
| 8 | [Constrained index selection](code/time_optimal_constrained_design_section8/README.md) | TimeOptAlg and TimeOptHeur; Table 2-style comparison, accuracy, budget trade-offs and scalability |
| 9 | [Storage layout and compression](code/phase4_compression_layout/README.md) | BS, cBS, cCS, cIS and padded layouts; two cardinalities; four plots and compression CSV |
| 10 | [Bitmap buffering](code/buffering_section10/README.md) | Paper/low-first/random policies, space–time curves, model comparison and allocation plots |
| 11 | [ClickHouse experiments](code/clickhouse_experiments_section11/README.md) | Explicit local/Cloud bitmap indexes and native text-index investigation; SQL, timings, storage and evidence |

Shared [bitmap utilities](code/common/bitmap_utils.py) provide construction, decomposition, operation counters, timing/cache helpers and reference checks used by the simulations. The Section 10 experiment counts simulated scans; it does not measure physical disk latency.

## Additional checks and extensions

The [focused report](bitmap_critique/ADDITIONAL_CHECKS.md) documents three extensions with checked-in figures:

1. **Equation (4) with unused digit combinations:** compare the estimate with exact enumeration over actual attribute values.
2. **Knee size under a fixed budget:** examine absolute index size and the fastest design fitting a storage cap as cardinality grows.
3. **Equality encoding with compression:** compare equality, range decomposition and component compression; these are storage comparisons, not compressed-query latency benchmarks.

Generators are in [bitmap_critique/sim](bitmap_critique/sim/). The runner generates result data and refreshes [these three plots](bitmap_critique/plots/). An additional compressed-trade-off generator and shared helpers are also included.

## ClickHouse experiments and results

The [experiment hub](code/clickhouse_experiments_section11/README.md) separates three tracks:

| Track | Recorded experiment | Main observation |
|---|---|---|
| A: local range decomposition | 100,000 rows per cardinality; C=100 and 1,000; four designs each; 2,000 timed queries including scans | Fastest tested designs were `<100>` at C=100 and `<25,40>` at C=1,000; four-component designs used the least storage |
| B: Cloud explicit indexes | 1,000,000 rows; C=1,000; equality, four range decompositions and binary; 2,310 timed queries including scans | Numeric scan had the lowest workload medians; binary had the smallest additional index storage; `<32,32>` was dominated among tested bitmap designs |
| C: native text index | Index metadata, EXPLAIN, direct-read comparison and posting-cache observations | Direct reading used an optimizer-generated UInt8 input; an observed cache hit avoided a repeated posting-list read |

For explicit indexes, our programs choose the bases and ClickHouse constructs the requested bitmap states. Native text-index construction follows an explicit index declaration. Neither experiment demonstrates automatic mixed-radix base selection. Native evidence contains a few recorded executions, not repeated benchmark medians. Local and Cloud runs differ in versions, layout, data, workloads and timing precision.

### Data, SQL and evidence

| Artifact | Location |
|---|---|
| Local method, design definitions and result table | [Local README](code/clickhouse_range_benchmark/README.md) |
| Local metadata, workload, timings, storage and original executed SQL | [Local results](code/clickhouse_range_benchmark/results/) |
| Organized local settings, datasets, eight builds, queries, storage and plans | [Local SQL](code/clickhouse_range_benchmark/sql/README.md) |
| Completed Cloud run, raw query logs, summaries and five original plots | [Final Cloud results](code/clickhouse_experiments_section11/cloud/results/final_reduced/) |
| Cloud construction, sample predicates, native index and cache SQL | [Reconstructed investigation SQL](code/clickhouse_experiments_section11/cloud/sql/clickhouse_experiments.sql) |
| All 462 Cloud design/operator/threshold cases | [Reconstructed workload SQL](code/clickhouse_experiments_section11/cloud/sql/benchmark_workload.sql) |
| Cloud runner and connection check | [Benchmark v2](code/clickhouse_experiments_section11/cloud/clickhouse_benchmark_v2.py), [connection check](code/clickhouse_experiments_section11/cloud/test_connection.py) |
| Native metrics transcribed from screenshots, with source references | [Native CSVs](code/clickhouse_experiments_section11/cloud/results/native/) |
| Screenshot selection and measurement boundaries | [Evidence manifest](code/clickhouse_experiments_section11/report/EVIDENCE_MANIFEST.md) |
| Six regenerated figures, in PNG and PDF | [Report figures](code/clickhouse_experiments_section11/report/figures/) |
| Offline audit and workload resource summaries | [Validation record](code/clickhouse_experiments_section11/report/artifact_validation.json), [resource CSV](code/clickhouse_experiments_section11/report/cloud_resource_summary.csv) |
| Imported-file checksums and provenance | [Cloud provenance](code/clickhouse_experiments_section11/cloud/provenance.json) |

The generated figures cover local space–time and predicate comparisons, Cloud storage, Cloud space–time, Cloud predicates and workload-separated latency distributions. Original plots remain unchanged beside their raw results. Planning documents retained in the experiment directories are historical inputs; use CSVs, run metadata and the evidence manifest to substantiate results.

## Setup

Use Python 3 and run commands from the repository root. The simulations and offline ClickHouse analysis use NumPy, Matplotlib and, for ClickHouse CSV analysis, pandas:

```bash
python3 -m venv .venv
source .venv/bin/activate
python3 -m pip install numpy matplotlib pandas
```

The local ClickHouse benchmark itself uses only the Python standard library, plus a running ClickHouse server. Cloud access additionally requires `clickhouse-connect`; the [Cloud requirements file](code/clickhouse_experiments_section11/cloud/requirements.txt) records package versions recovered from the supplied environment. Offline plots/audits do not require a server or Cloud credentials.

## Running simulations

Representative commands, including the later sections:

```bash
# Equality and range encoding
python3 code/encoding_comparison_section2/code/equality_vs_range_encoding_benchmark.py

# RangeEval and RangeEval-Opt
python3 code/range_eval_algorithms_section3_1/code/rangeeval_vs_rangeeval_opt_benchmark.py

# Constrained index selection
python3 code/time_optimal_constrained_design_section8/code/time_optimal_index_selection_simulation.py

# Section 9: quick compression run; omit --quick for the default dataset
python3 code/phase4_compression_layout/compression_layout_simulation.py --quick

# Section 10: buffering policies and analytical-model checks
python3 code/buffering_section10/code/buffering_simulation.py

# Additional model, budget and compression checks
bash bitmap_critique/run_additional_checks.sh
```

For the other simulations, follow the linked experiment README and its executable under `code/`. Generators usually overwrite their existing result files. Runtime and storage requirements depend on the selected cardinality, record count and search space.

## Reproducing the ClickHouse analysis offline

```bash
# Local translation checks: 4,400 thresholds
python3 code/clickhouse_range_benchmark/code/validate_expressions.py

# Recompute saved statistics/Pareto membership and check 30,000 Cloud expressions
python3 code/clickhouse_experiments_section11/validate_artifacts.py

# Regenerate six PNG/PDF figures from recorded CSVs
python3 code/clickhouse_experiments_section11/plot_results.py

# Regenerate organized/reconstructed SQL without running database queries
python3 code/clickhouse_range_benchmark/code/export_report_sql.py
python3 code/clickhouse_experiments_section11/cloud/export_workload_sql.py
```

The audit verifies all 2,310 recorded Cloud answers and completed-log coverage, recomputes Cloud/local timing summaries and checks the Cloud generator's set semantics. It does not reproduce server performance or rerun the native-index investigation.

## Running new ClickHouse benchmarks

**Local:** start an isolated ClickHouse HTTP server, defaulting to `http://127.0.0.1:18123/`, then run:

```bash
python3 code/clickhouse_range_benchmark/code/benchmark.py \
  --rows 100000 --repeats 10 --output /tmp/bitmapbench-local-new-run
```

The runner creates a fresh randomly named database and retains it for inspection. Use a separate output directory for new runs to preserve the recorded results. Connection and SQL details are in the [local README](code/clickhouse_range_benchmark/README.md).

**Cloud:** create the required tables using the [reconstructed SQL](code/clickhouse_experiments_section11/cloud/sql/clickhouse_experiments.sql), reviewing the construction sections for a fresh schema. Inserts are not idempotent, and the consolidated script was not replayed as a batch. With `clickhouse-connect` installed, the read-only benchmark against existing tables is:

```bash
python3 code/clickhouse_experiments_section11/cloud/clickhouse_benchmark_v2.py \
  --reps 5 --warmups 1
```

The driver prompts for host, username and password, and writes a new timestamped result directory. The command matches the recorded final run's repetitions and warm-up count. Native EXPLAIN/direct-read/cache queries are separate sections of the investigation SQL.

## Reading the results

- Analytical scan/operation counts, Python bitmap timings and server query latencies measure different things.
- Packed bits, serialized states/table data, physical part bytes and query memory are separate metrics. Check each experiment's definitions and units.
- A fastest or smallest design is a winner among tested candidates for that workload, not a universal optimum.
- Compression ratios depend on encoding, layout, ordering and data distribution. The additional checks qualify broad claims from the original model.
- The recorded ClickHouse experiments do not establish a theoretical knee, automatic mixed-radix selection, or a controlled local-versus-Cloud speed comparison.
