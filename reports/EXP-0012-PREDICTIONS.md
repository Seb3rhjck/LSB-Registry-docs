# EXP-0012 predictions (registered before running)

Reason for the experiment: EXP-0011 demonstrated native == wasm32 for one input file (d=10, f=3, s=120) and three cameras. Before claiming equality as a general property, the same test is extended to inputs that vary fanout, rotation step and depth. The hypothesis is that equality holds for any valid input. It may fail. A failure is recorded, not hidden, and identifies the first differing statistic.

Inputs (generated with exp/gen_b2.c; each within the 65536-leaf budget):
- E1: d=10, f=2, s=120  (1024 leaves)
- E2: d=6,  f=5, s=120  (15625 leaves)
- E3: d=10, f=3, s=90   (59049 leaves)
- E4: d=6,  f=3, s=120  (729 leaves)

Camera: center = first leaf in depth-first order (reader "first" mode), zooms 4, 16, 64, cull = 1.

Predictions:
- P1: native == wasm32 (identical output line) for all 12 pairs (4 inputs x 3 zooms).
- P2: control (cull = 0, zoom 4) draws = f^d for each input (1024, 15625, 59049, 729).
- P3: max_depth = d for each input.
- P4: lit > 0 for each input at zoom 4. A VACUO case is not evidence and is reported as such.

Decision rule: P1 is required to state equality beyond one input. Any DIFERENTE is recorded with its input and zoom. If P1 fails, R4 is limited to the inputs where it holds, and the failing input is investigated before any general claim.
Status: REGISTERED
