# EXP-0005 partial result, format C

Predictions: reports/EXP-0005-PREDICTIONS-2.md (registered before the run)
Observed (sh exp/run_exp0005.sh):
d=3 raw=168 gz=93; d=4 raw=198 gz=98; d=5 raw=228 gz=103
d=6 raw=258 gz=107; d=7 raw=288 gz=112; d=8 raw=318 gz=117
A raw: d=3,4,5 measured (864, 2484, 7344); d=6,7,8 by formula (21924, 65664, 196884).

P1 CONFIRMED. P2 REFUTED (117 > 100). P3 CONFIRMED (formula). P4 CONFIRMED.
Cause of P2: each REF stores its target index, so the value changes per level and gzip cannot repeat the pattern. Relative references (variant C2) are untested.
Status: CURRENT
