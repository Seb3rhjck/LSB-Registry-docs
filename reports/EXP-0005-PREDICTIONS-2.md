# EXP-0005 predictions, second registration (registered before execution)

Supersedes the B-only predictions in reports/EXP-0005-PREDICTIONS.md for the decision. Those predictions for B remain valid.
Date: 2026-12-27

## Format C under test (experimental)
- Entry REF to template 0.
- Templates 0..d-1: LAYER "t", three REF nodes to template k+1, END.
- Leaf template d: LAYER "t", RULE color 0x0000FF, RULE rotate number 120, END.
- Root LAYER "root" containing the entry REF, closed by END.
- New node kind REF = 0x4 (requires REV6). Value = target template index.
- Strings: root, t, color, rotate.

Nodes N_C = 5d + 7.
Raw bytes B_C = 6 + 6*N_C + 30 = 30d + 78.

## Format A (path already measured, REV5 expansion)
Raw bytes B_A = 54 + 30 * 3^d (matches EXP-0003 for d = 3, 4, 5).

## Predictions
- P1: B_C for d = 3..8 is 168, 198, 228, 258, 288, 318 bytes exactly.
- P2: gzip of C grows slowly with d, at most 100 bytes for d = 8.
- P3: B_A at d = 8 is 196884 bytes. It is not compilable within the 4096-token limit (already measured at d = 6).
- P4: the validator rejects C files with "variante/tipo desconocido" (kind 0x4), as expected: C is not in REV3 or REV4.
- P5 (B, not generated yet): B raw is constant in d, in the range 90 to 130 bytes.

## Decision rule (fixed before measuring)
Among formats that (a) keep reader stack bounded by d and (b) use no dynamic memory, choose the one with the smallest compressed size at d = 8.
- If B is smaller than C at d = 8 and meets (a) and (b), B is chosen, and this is reported.
- Otherwise C is chosen.

Status: REGISTERED
