# EXP-0009 result (corrected reader, non-vacuity required)

Predictions: reports/EXP-0009-PREDICTIONS.md
Observed:
- zoom 1: nolod draws 59049, cull draws 59049, lit 692, hashes equal.
- zoom 4: lit 0 for both modes (VACUO). Hashes equal only because both are empty.
- zoom 64: lit 0 for both modes (VACUO). Same.

Results:
- V1 REFUTED for zoom 4 and 64 (empty images).
- V2 valid only at zoom 1 (EXACTO on a non-empty image). At zoom 4 and 64 it is not evidence.
- V3, V4: not interpretable (the control is empty).
- V5 CONFIRMED (max_depth 10, 2, 1).

Cause: the view mapping in reader.c scales the pattern by zoom, so zoom > 1 moves the whole pattern outside the 256 px window. This is a prototype defect, not a property of the culling.

Decision: DEC-0001 unchanged. Culling is exact at zoom 1 only. Its work reduction is NOT demonstrated. EXP-0010 needs a view that contains visible leaves at every zoom.
Status: INCONCLUSIVE for V3 and V4.
