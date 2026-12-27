# EXP-0006 result

Predictions: reports/EXP-0006-PREDICTIONS.md (registered before generating B2)

Validator, format B (EXP-0005):
- lsb_validate exp/out/b3.bin: "INVALIDO en byte 0xc: tipo de nodo desconocido", rc=1.
- Q4 CONFIRMED for B. The node at byte 0xc has kind 0x5 (REC), unknown in REV3 and REV4.

Validator, format B2:
- PENDING: to be recorded after running lsb_validate on exp/out/b2_3.bin.

Sizes (B2): PENDING, to be recorded from sh exp/run_exp0006.sh.

Status: PARTIAL
