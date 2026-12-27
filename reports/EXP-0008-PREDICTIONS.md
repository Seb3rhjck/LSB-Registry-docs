# EXP-0008 predictions (registered before implementation of culling)

Question: can exact off-screen culling reduce work without changing the image?
Control: nolod (full traversal). Test: cull (skip subtrees whose bounding square misses the viewport).
Bounding radius of a subtree of size L: R = L/(f-1), rounded up. Proven in the report, not assumed.

- X1: framebuffer hash of cull equals nolod for d=10, zoom 1, 4, 64. (exactness)
- X2: draws(cull) < draws(nolod) at zoom 64.
- X3: draws(cull) at zoom 64 is at most 25% of 59049.
- X4: max depth does not exceed d.
- X5: no dynamic allocation (symbol check, as in EXP-0007).

Decision rule: if X1 fails, culling is not exact and is discarded. If X1 holds and X2 or X3 fail, culling is exact but insufficient; the option is recorded and the cost stays as in DEC-0001.

Status: REGISTERED
