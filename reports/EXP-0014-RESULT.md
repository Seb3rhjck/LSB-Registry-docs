# EXP-0014 result (timing baseline, process-level)

Predictions: reports/EXP-0014-PREDICTIONS.md
Environment: aarch64, clang 21.1.8, Node v26.3.1, 2026-12-27.
Observed (median of 5, process-level, shell timing):
- generate: 43 to 60 ms per file
- native: 44 to 54 ms per run (seed 200: 54)
- wasm (Node): 377 to 414 ms per run
- EXP-0013 total: 110371 ms

Results: T2 CONFIRMED, T3 CONFIRMED, T4 CONFIRMED. T1 REFUTED for seed 200 (54 > 50).
Limitation: these times include process creation and file I/O. They do not isolate render time. They are NOT a valid baseline for the render cost.
Status: CURRENT (process-level only)
