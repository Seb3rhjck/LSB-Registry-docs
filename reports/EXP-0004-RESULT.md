# EXP-0004 result

Predictions: reports/EXP-0004-PREDICTIONS.md (registered before the run)

Observed (sh exp/run_exp0004.sh):
- d=3: smart_raw=671 smart_gz=119 lsb_raw=864 lsb_gz=93 ratio=0.78
- d=4: smart_raw=1886 smart_gz=134 lsb_raw=2484 lsb_gz=114 ratio=0.85
- d=5: smart_raw=5531 smart_gz=169 lsb_raw=7344 lsb_gz=165 ratio=0.98

Results: P1 CONFIRMED, P2 CONFIRMED, P3 CONFIRMED (rule not met at d=4 and d=5).
Consequence: EXP-0003 decision is REFUTED. The size of path A grows with 3^d and does not beat a reasonable CSS baseline.

Status: CURRENT
