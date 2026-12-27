# EXP-0012 result (R4 extended to four inputs)

Predictions: reports/EXP-0012-PREDICTIONS.md (registered before running)
Script: exp/reader/run_exp0012.sh

Observed:
- E1 (d=10,f=2,s=120): control zoom 4 draws 1024 = 2^10, max_depth 10. Native == wasm at zoom 4, 16, 64.
- E2 (d=6,f=5,s=120): control draws 15625 = 5^6, max_depth 6. Native == wasm at zoom 4, 16, 64.
- E3 (d=10,f=3,s=90): control draws 59049 = 3^10, max_depth 10. Native == wasm at zoom 4, 16, 64.
- E4 (d=6,f=3,s=120): control draws 729 = 3^6, max_depth 6. Native == wasm at zoom 4, 16, 64.

Results:
- P1 CONFIRMED: 12 of 12 pairs identical.
- P2 CONFIRMED. P3 CONFIRMED. P4 CONFIRMED (zoom 4); E1 at zoom 64 has lit = 4, non-empty but weak evidence.

Additional finding (not predicted): at zoom 4, culled (cull=1) hash equals control (cull=0) hash for all four inputs. Exactness of culling is confirmed on four inputs, not only one.

Scope limits:
- Four inputs, one camera each, three zooms. A sample, not a general proof.
- Shows port fidelity between native and wasm32 (same source). Does not show conformance to REV6; that needs values calculated by hand, not produced by the reader.
- Control hashes at zoom 16 and 64 were not computed; exactness at those zooms is not claimed here.

Status: CONFIRMED (scope as above)
