# DEC-0001: No level-of-detail (LOD) approximation in the reader

Status: DECIDED (2026-12-27)
Scope: LSB reader, REV6 section 8 (rendering)
Supersedes: none. Records the outcome of EXP-0007, finding F1.

## Decision

The reader renders exactly. No sub-pixel subtree is replaced by an approximation. LOD is not part of the format or of the reader.

## Reasons

1. Determinism. REV1 requires bit-for-bit equivalence across platforms. An approximation rule adds a second source of truth for the image, which weakens that guarantee.
2. Honesty of the output. An approximated fractal looks like the exact one but is not. Presenting it as the exact pattern would be misleading.
3. Testability. An exact renderer can be checked against a control (EXP-0008 uses the full traversal as control). An approximation cannot be checked that way.

## Consequences

- Without culling, work per frame is f^d draws. The draw budget (65536) limits depth to 10 for f=3.
- Zoom is limited by coordinate width (int64 overflow beyond about 5.5e11 at 256 px) before rebasing is applied.

## Options kept open (none approved yet)

O1. Exact off-screen culling (EXP-0008). Skips a subtree only when its bounding square does not touch the viewport. Exact by construction. Status: under test.
O2. Rebasing (REV6 section 7, approved). Extends zoom beyond the coordinate limit without approximation.
O3. Normative approximation mode. Would be a separate, explicitly named render mode with its own contract, never the default. Requires a future revision (REV7). Status: not proposed.
O4. Memoization of identical subtrees. Exact, useful for self-similar patterns. Status: idea only.

Status: DECIDED
