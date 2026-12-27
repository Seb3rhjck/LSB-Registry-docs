# IMPL-STATUS-0002

Status: CURRENT
Date: 2026-12-27
Describes: implementation state of lyc2lsb against LSB-RE-20261223-0003-AST-SPEC (REV3, frozen)
Code repository: https://github.com/Seb3rhjck/LSB.git
Commits: 78842a4 (LAYER_END), ac252c5 and 27b4bd6 (length, angle, percent)
Reference output: tests/golden/mandala.lsb, SHA-256 a11199acb5980fb5af5af5274a6e120a0d4e02aa7121d4f08bd8ca996a01174f (GOLDEN-0001)

## 1. Implemented

- REV3 §3 (header, node records, string table): implemented.
- REV3 §4 (LAYER, RULE, LAYER_END): implemented. The mandala output was checked byte by byte against REV3 §8.
- REV3 §5 (rule types): color, length, angle, percent and number are implemented. time is not.
- REV3 §6 (value encodings):
  - color: implemented and tested.
  - length: px, vw, vh, em and rem, with a 20-bit signed range check. Implemented and tested.
  - angle: centidegrees, modulo 360. Implemented and tested.
  - percent: 0 to 100%, rounded. Implemented and tested.
  - number: implemented and tested.
  - time: not implemented.
- REV3 §7 (expressions): implemented. Percent and length operands are not accepted inside cal().
- REV3 R1 to R7: implemented as amended by REV3 (R6 uses LAYER_END).

## 2. Test coverage

- tests/test_all.c: 38 tests passing, run with AddressSanitizer and UndefinedBehaviorSanitizer.
- tests/test_measures.c: 24 tests passing, including the six examples in REV3 §6 (16px, 16em, -1px, 45.5deg, 50%, 100%).
- tests/parity.sh: es, en and zh outputs are byte-identical and equal the golden file.

## 3. Not implemented

- time encoding (REV3 §6).
- ANIMATE and KEY (phase 2, not in REV3 scope).
- lsb_validate checks the header only. Node records and the string table are not validated.
- Decimal values with more than 4 decimal places are rejected. REV3 does not define this limit; it must be decided in a future revision.

## 4. Relation to REV3

REV3 §9 lists LAYER_END, angle, length, percent and time as not implemented. That statement is out of date for LAYER_END, angle, length and percent. REV3 is frozen and is not edited; this report supersedes §9 for implementation status only. Time remains pending.
