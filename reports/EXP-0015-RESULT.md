# EXP-0015 result (in-process render time)

Predictions: reports/EXP-0015-PREDICTIONS.md
Method: median of 20 renders per seed, render only (lsb_render in native, render call in wasm). CSV: exp/out/bench/render_exp0015.csv.

Observed (median, ms):
- seed 1:   native 0.156  wasm 0.704  pushes 1089
- seed 50:  native 0.277  wasm 0.821  pushes 3292
- seed 100: native 0.709  wasm 1.113  pushes 11741
- seed 150: native 0.094  wasm 0.654  pushes 10
- seed 200: native 0.094  wasm 0.696  pushes 11

Results:
- R1 CONFIRMED (max 0.709 ms against a 15 ms limit).
- R2 CONFIRMED (max 1.113 ms against a 60 ms limit).
- R3 CONFIRMED for all seeds; ratio ranges from 1.6 to 7.4 (predicted 1.5 to 10).
- R4 PARTIAL: monotone trend with pushes in the sample, but five samples cannot confirm proportionality. Seed 150 (10 pushes) is at the clock floor.

Limits:
- Shell reads of the timer are at the resolution limit for values below about 0.1 ms.
- Pushes count traversal work, not draws. Seed 100 has many pushes and few draws; the per-operation cost is not isolated here.
- Native and wasm run on the same device under Node; wasm times include the cost of the JS-to-wasm call.

Replaces EXP-0014 as the render baseline. EXP-0014 remains valid as the process-level baseline.
Status: CURRENT (partial for R4)
