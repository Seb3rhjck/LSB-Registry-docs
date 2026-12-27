# EXP-0014 predictions (timing baseline; registered before measuring)

Purpose: establish a reproducible timing baseline for the test suite and each phase.
Environment: Termux on Android (aarch64), clang 21.1.8, Node.js (version recorded at run time).

Predictions:
- T1: the native reader takes under 50 ms per run for inputs up to 59049 leaves.
- T2: the wasm run is dominated by Node startup, and takes between 200 ms and 800 ms per run.
- T3: total EXP-0013 time is between 60 s and 180 s, consistent with the observed run over 60 s.
- T4: file generation (gen_b2 via awk and C) takes under 100 ms per file.

Measurement: median of 5 repetitions per phase on a fixed sample of 5 inputs (seeds 1, 50, 100, 150, 200), plus one full run of EXP-0013 timed as a whole.
Status: REGISTERED
