# EXP-0016 result (square leaves with per-level scale)

Predictions: reports/EXP-0016-PREDICTIONS.md
Code: exp/reader/core.c (scale rule 0x07 read from the REC body; square leaves)
Camera: first leaf of the sample, raw 8377100, 0.

Results:
- Q1 CONFIRMED at zoom 4: hash d5f69a44 (baseline EXP-0012 E4).
- Q1 CHANGED at zoom 16: hash 90e95629, leaves 6 px. Expected consequence of the rule; not a compatibility failure at zoom 4.
- Q2 CONFIRMED: scale 1/2, d=6, zoom 1: side_min = side_max = 4, draws 729.
- Q4 CONFIRMED: 12 of 12 native/wasm32 pairs identical (e16_def and e16_half, zooms 1, 4, 16, 64).
- Q5 CONFIRMED after correction: an asm barrier prevents the compiler from turning the clearing loop into memset. No dynamic or libc symbols in core.o.
- Exactness CONFIRMED: cull 0 and cull 1 hashes equal in 8 of 8 rows.

Caveats:
- Culling counts changed (E4 zoom 4: 4 to 8 culled). The culling radius now includes the leaf side. The image is unchanged; the count difference is expected.
- e16_half zoom 64 hash 5e509dc5 equals the empty-image hash of EXP-0009. Non-vacuity of that row is checked by the command in the lit check; if lit = 0, that row is not evidence.
- Only one file and one camera. Shape variety requires squares at internal nodes (EXP-0017), not tested here.

Status: CONFIRMED for Q1 (zoom 4), Q2, Q4, Q5 and exactness, with the caveats above.

## Correction (2026-12-28)

- The row e16_half zoom 64 (hash 5e509dc5) is VACUO: lit = 0. Not evidence of exactness.
- Cause: the camera 8377100 0 was taken from e16_def. The "first" mode of reader.c uses the REV6 geometry without the scale rule, so it does not give a leaf of e16_half. The camera was not a leaf of its own pattern.
- Effect: exactness is confirmed for e16_half only at zooms 1, 4 and 16 (lit > 0). Zoom 64 is re-measured with a camera taken from the new core.
- Other results are unchanged.

## Correction 2 (2026-12-28): valid matrix with camera at the first leaf

Camera per file: e16_def 8377100,0; e16_half 11010045,0 (first_raw from core).
Results: 8 of 8 rows NO_VACUO and EXACTO (cull 0 == cull 1).
Caveat: e16_half at zoom 16 and 64 has lit 16384 and 65536 (full frame). The leaf side scales with zoom, so one leaf covers the viewport at high zoom. The exactness check is valid, but the image is not a fractal at those zooms; the evidence for shape is limited to zoom 1 and 4.
Decision for the demo: pending (zoom limit, amendment for leaf subdivision, or documented behaviour).
