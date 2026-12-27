# EXP-0005 predictions, format B (registered before generating B)

Format B under test (experimental): one recursive template, depth in a single entry node.
Nodes (8, for every d):
1 LAYER root
2 REC  value=d, name=t        entry: expand template t to depth d
3 LAYER t
4 RULE color 0x0000FF
5 RULE rotate number 120
6 REC  value=3, name=t        recursive call with fanout 3, depth decreases by 1
7 LAYER_END
8 LAYER_END
New node kind REC = 0x5 (requires REV6).
Raw bytes = 6 + 6*8 + 30 = 84, for every d.

Predictions:
- P5: raw size is exactly 84 bytes for d = 3..8.
- P6: gzip is between 80 and 100 bytes for every d, and does not grow with d.
- P7: validator rejects B (unknown kind 0x5), as expected.
- P8: reader work = 3^d leaves; stack depth = d (bounded by the 32-level limit of REV1 §9); no dynamic memory.

Decision rule effect: if P6 holds, B is smaller than C at d = 8 (117 bytes). B meets the bounded-stack and no-heap condition (P8), so the rule selects B. This is reported, not decided by hand.

Status: REGISTERED
