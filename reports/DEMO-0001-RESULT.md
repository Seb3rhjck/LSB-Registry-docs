# DEMO-0001 result (web demo, mobile browser)

Predictions: reports/DEMO-0001.md (registered before publication)
URL: https://seb3rhjck.github.io/LSB/ (verified loaded on a mobile browser)
Evidence (SHA-256 of the captures, kept as received):
- 1000162698.jpg  35515ae65e6af820140d907402c79e304442235775785b2fada3d8e9be020637  (URL, page loaded)
- 1000162699.jpg  495bd26872422d5747e7d9aa434d5f1ecb3d596b121e0edbed2f06300cccc3d5  (d=6, zoom 1)
- 1000162700.jpg  f83b853c711f2922f0cd036c9d2ed8aa413810d821a3bcc379675a08e1ad2ef2  (zoom 8, cull on)
- 1000162701.jpg  95354f04193363f2c52cbec87c3530b3852da53c6ff62a85df96bdd302b6ab4f  (zoom 128, cull on)

Observed values (from captures):
- zoom 1:   draws 729, culled 0,  lit 517, max_depth 6, pushes 1093, render 5.90 ms (first render)
- zoom 8:   draws 51,  culled 10, lit 34,  max_depth 6, pushes 91,   render 0.30 ms
- zoom 128: draws 9,   culled 8,  lit 3,   max_depth 6, pushes 25,   render 0.10 ms

Checks:
- The page loads and renders with the published lsb.wasm: CONFIRMED.
- Zoom and pan respond; culling reduces draws as zoom increases: CONFIRMED.
- Stats match the native reader for the same sample (DEMO-0001, hash 51e08434): CONFIRMED on the native/wasm cross-check; the mobile render is consistent with it (729 draws matches the expected 3^6).
- Desktop layout (scaled canvas): observed to work without loss of function. Qualitative; not measured.

Limitations recorded:
- Browser console log not captured (not available on this device). Evidence is the screenshots above.
- Visual result: the demo renders each leaf as a single point, so no figures of different sizes appear. Cause: the reader plots one pixel per leaf and does not read the per-level scale rule (REV6, variant 0x07). The sample generator does not emit that rule. This is the current implementation, not a format error.
- The first render time (5.90 ms) may include warm-up; later renders are lower.

Status: CONFIRMED for loading, navigation and culling. Visual figures: NOT YET (pending scale-aware leaves).
