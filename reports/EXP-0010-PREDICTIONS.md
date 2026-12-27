# EXP-0010 predictions (registered before running)

Question: with the view centered on a leaf, is exact culling image-preserving and does it reduce work?
Pattern: B2, d=10, f=3, s=120, 256 px viewport, file tests/golden-equivalent exp/out/r_b2_10.bin.
View center: the first leaf in depth-first order at zoom 1 (computed by the reader, mode "first").
Zooms: 4, 16, 64.

- W1: lit > 0 for nolod at zoom 4, 16 and 64 (non-vacuous).
- W2: hash(cull) = hash(nolod) at zoom 4, 16 and 64 (exactness).
- W3: draws(cull) < draws(nolod) at zoom 16 and 64.
- W4: at zoom 64, draws(cull) <= 100.
- W5: max_depth(cull) <= d.

Decision rule: W1 and W2 are required. If W2 fails, culling is discarded (DEC-0001 unchanged). If W2 holds and W3 or W4 fail, culling is exact but insufficient, and this is recorded as a limit.
Status: REGISTERED
