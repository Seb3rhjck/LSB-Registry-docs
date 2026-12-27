# EXP-0006 result (format B2)

Predictions: reports/EXP-0006-PREDICTIONS.md (registered before generating B2)

Sizes (sh exp/run_exp0006.sh, f=3, s=120):
d=3..8: B2_raw = 57 in all rows; B2_gz = 66 in all rows.
C_gz at the same depths: 93, 98, 103, 107, 112, 117.

Validator (lsb_validate exp/out/b2_3.bin): "INVALIDO en byte 0xc: tipo de nodo desconocido", rc=1.

Q1 CONFIRMED. Q2 CONFIRMED. Q4 CONFIRMED.
Q3 PENDING: reader prototype, count of draws = 3^d.
Q5 PENDING: reader prototype, angles for d=2, f=3, s=120 = {0,120,240}, three each.

Status: PARTIAL
