# EXP-0007 result (reader prototype)

Predictions: reports/EXP-0007-PREDICTIONS.md (registered before implementation)
Code: exp/reader/reader.c, exp/reader/run_exp0007.sh

R5 CONFIRMED: nolod d=10 draws = 59049.
Q5 CONFIRMED: d=2 leaf angles 0, 120, 240 with multiplicity 3 each.
R1 CONFIRMED: LOD work identical for d=10 and d=20 (729 at zoom 1; 2187 at zoom 4), identical framebuffer hashes.
R2 CONFIRMED: max depth 6 (zoom 1) and 7 (zoom 4).
R3 CONFIRMED by symbol inspection: no malloc/calloc/realloc/free in reader.o. The printed allocs field was a literal and is removed.
R4 PENDING: native vs wasm32 framebuffer comparison.

Findings:
F1. LOD is an approximation (sub-pixel subtrees drawn as one point). REV6 §8 requires exact rendering. Must be declared normative or removed before REV6 is frozen as final.
F2. Coordinate width, not stack depth, bounds zoom: overflow of int64 at zoom > 2^39 (about 5.5e11). Depth at that zoom is 30, within the 32-level limit. Beyond that zoom, rebasing is required.

Decision: NOT CLOSED. R4 and F1 must be resolved first.
Status: PARTIAL
