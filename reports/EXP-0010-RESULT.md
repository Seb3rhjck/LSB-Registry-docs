# EXP-0010 result (exact culling, camera centered on a leaf)

Predictions: reports/EXP-0010-PREDICTIONS.md
View center (raw, 2^16 units): 8388464, 0 (first leaf in depth-first order, computed by the reader).
Observed (sh exp/reader/run_exp0010.sh):
- zoom 4:  nolod draws 59049, cull draws 6561, lit 319, hashes equal
- zoom 16: nolod draws 59049, cull draws 2187, lit 366, hashes equal
- zoom 64: nolod draws 59049, cull draws 729,  lit 246, hashes equal

Results:
- W1 CONFIRMED (no vacuous images).
- W2 CONFIRMED (exact at all three zooms, on non-empty images).
- W3 CONFIRMED (fewer draws at zoom 16 and 64).
- W4 REFUTED (729 draws at zoom 64, predicted <= 100).
- W5 CONFIRMED (max depth 10).

Finding: the bounding-square culling is exact but cuts at level 6, leaving 729 = 3^6 subtrees, each of 3^4 leaves. Its reduction is limited by the box size relative to the viewport. A finer criterion would be needed for W4; it is not tested here.

Decision: culling is ADOPTED as an exact optimization (DEC-0001 remains: no approximation). Reduction of 8x to 81x against the full traversal is measured; reduction to 100 draws is NOT claimed.
Status: CURRENT
