# EXP-0005 predictions (registered before execution)

Question: does a recursive template (path B) keep file size independent of depth, and what does the reader pay?

Format under test (experimental, not yet specified): one template of the fractal body plus a REPEAT count per level.
Depths: d = 3 to 8.

Predictions:
- P1: raw file size is constant in d (variation under 10 bytes across d = 3..8). Estimate: 60 to 90 bytes.
- P2: gzip size is constant in d (variation under 10 bytes). Estimate: 50 to 80 bytes.
- P3: leaves drawn by the reader = 3^d (d=8: 6561), so reader work grows as 3^d while file size does not.
- P4: the reader needs a stack of at most d levels; memory is independent of 3^d.

Decision rule (fixed before running):
- If P1 and P2 hold, path B is the default for recursive patterns, and REV6 must amend REV1 §4 (bounded expansion, no heap).
- If P1 fails, path B has no size advantage and is dropped.

Status: REGISTERED
