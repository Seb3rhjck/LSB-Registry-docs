# EXP-0008 result

Predictions: reports/EXP-0008-PREDICTIONS.md
Observed: culling never removed a visible subtree at zoom 1 (cull draws = nolod draws = 59049), and zoom 4 and 64 produced empty images (lit = 0).
Status: INCONCLUSIVE. No culling occurred on a non-empty image, so exactness (X1) was not tested. X2 and X3 were not testable.
Cause: prototype zoom bug, corrected in reader.c (zoom as view window).
