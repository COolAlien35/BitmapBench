#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/sim"
mkdir -p ../results ../plots
python3 exp1b_knee_vs_cardinality.py
python3 exp2_model_and_heuristic.py
python3 exp4_zlib_replication.py
python3 make_plots.py
