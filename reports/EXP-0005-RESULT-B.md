# EXP-0005 result, format B

Predictions: reports/EXP-0005-PREDICTIONS-B.md (registered before generating B)
Observed (sh exp/run_exp0005_b.sh):
d=3..8: B_raw=84 in all rows; B_gz = 84, 87, 87, 87, 86, 87
C_gz at the same depths: 93, 98, 103, 107, 112, 117

P5 CONFIRMED (84 bytes exactly).
P6 CONFIRMED (80 to 100; no growth with d).
P7 PENDING: validator result to be recorded.
P8 NOT VERIFIED: requires a prototype reader that counts stack depth and allocations.

Limitations recorded before any decision:
L1. The semantics of REC (termination, fanout, depth decrement) are not specified. The size is valid for the layout; it is not a usable format until REV6 defines it.
L2. Work is 3^d leaves per frame and is not bounded by the stack. A work budget is required (proposal: 65536 leaves per frame, which limits depth to 10 with fanout 3).

Status: CURRENT
