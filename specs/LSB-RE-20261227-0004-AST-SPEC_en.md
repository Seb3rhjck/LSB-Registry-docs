Registry-ID: LSB-RE-20261227-0004-AST-SPEC
Version: REV4-DRAFT
Date: 2026-12-27
Author: Sebastian Ordoñez (Balthier)
Status: FROZEN (2026-12-27). Changes require a new revision.
Canonical-Lang: en
Supplementary-Lang: es, zh (translations follow the frozen English text)
Supersedes: none for the format. Amends REV3 §5, §6 and §9. REV3 is not modified.
Corrections: audit/ERRATA-0003.md
Legal-Framework: LSB-PRIVATE-1.0
Integrity: audit/CHAIN.tsv (SHA-256). No hashes are stored in this document.

# LSB-RE-20261227-0004-AST-SPEC
## Abstract Semantic Model v4 for LayerStylesBase

## 1. Scope

REV4 completes the value encodings left open in REV3 and makes the numeric input rules explicit. The binary layout (header, node records, string table) is unchanged from REV3. A file valid under REV3 remains valid under REV4, except for files that use the time rule type, which REV3 did not define.

## 2. Changes from REV3

1. Time (variant 0x05) is defined. REV3 §5 listed it, but §6 gave no encoding.
2. Numeric input precision is fixed: at most four decimal digits. More digits are a compile error. REV3 did not state this limit.
3. Conversions must be exact. When a decimal input converts to an integer unit (px, centidegrees, milliseconds), the result must be an integer. Otherwise it is a compile error.

## 3. Numeric input

A numeric literal is an unsigned decimal of up to nine digits, with an optional decimal point and up to four digits after it. A leading minus sign is allowed where REV3 allows it (lengths and angles). Percent and number do not accept a minus sign except that -0 is treated as 0.

## 4. Time (variant 0x05)

Accepted units: ms and s.

value = milliseconds, unsigned integer, range 0..16777215.

Conversion: ms = number for ms; ms = number * 1000 for s. The result must be an integer. Examples:

  200ms   -> 200   -> 0x0000C8
  1.5s    -> 1500  -> 0x0005DC
  0.25s   -> 250   -> 0x0000FA
  2.5ms   -> error (not an integer number of milliseconds)
  0.0001s -> error (0.1 ms is not an integer number of milliseconds)

Negative time values are a compile error.

## 5. Rule types (variant)

0x01 color
0x02 length
0x03 angle
0x04 percent
0x05 time
0x06 number
0x00 and 0x07 to 0x0F are reserved. A compiler must not emit them.

## 6. Encodings

Color, length, angle, percent and number are as defined in REV3 §6. This revision does not change them.

## 7. Error summary

The following are compile errors:
- more than four decimal digits;
- a conversion that does not produce an integer in its target unit;
- a value outside its range (length, angle after modulo rule, percent 0..100%, time 0..16777215, number 0..16777215);
- an unknown unit;
- a negative value where none is allowed.

## 8. Validation

A conforming validator must accept variant 0x05 and check that its value is in 0..16777215. A file that uses variant 0x00 or 0x07 to 0x0F is invalid.

## 9. Implementation status

Not yet implemented in lyc2lsb: time parsing and emission. The validator (validator/lsb_validate.c) rejects time until the validator change in this revision is applied.

## 10. Language

The English text is canonical. Spanish and Chinese are supplementary translations. If they differ, the English text prevails.
