# EXP-0004 predictions (registered before execution)

Question: does the decision of EXP-0003 hold against a reasonable HTML+CSS baseline?
Baseline: one CSS class for all leaves (all leaves share color and rotation), no ids.
Same decision rule as EXP-0003: lsb_gz <= 0.8 * smart_gz, for d = 4 and 5.

Estimate of raw size at d=5: leaves 243 * ~19 bytes + internal 121 * ~12 bytes + CSS ~ 6.2 KB, against lsb_raw 7344.

Predictions:
- P1: smart_raw < lsb_raw at d=5 (estimate 6.2 KB vs 7.3 KB).
- P2: smart_gz is of the same order as lsb_gz (within a factor of 2).
- P3: the rule FAILS at d=4 and d=5: lsb_gz > 0.8 * smart_gz.
If P3 holds, path A is not justified by size alone and the decision changes.

Status: REGISTERED
