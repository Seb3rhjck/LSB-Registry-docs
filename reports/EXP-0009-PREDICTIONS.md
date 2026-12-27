# EXP-0009 predictions (corrected reader; registered before running)

Question: is exact off-screen culling image-preserving and does it reduce work, on non-empty images?
Pattern: B2, d=10, f=3, s=120, fixed size 256 px; zoom is a view window.

- V1: lit > 0 for nolod at zoom 1, 4 and 64 (non-vacuous).
- V2: hash(cull) = hash(nolod) at zoom 1, 4 and 64 (exactness).
- V3: draws(cull) < draws(nolod) at zoom 4 and 64.
- V4: at zoom 64, draws(cull) <= 25% of 59049 (14762).
- V5: max_depth <= d.

Decision rule: V1 and V2 are required. If V2 fails, culling is discarded (DEC-0001 unchanged). If V2 holds and V3 or V4 fail, culling is exact but insufficient, and this is recorded as a limit.
Status: REGISTERED
