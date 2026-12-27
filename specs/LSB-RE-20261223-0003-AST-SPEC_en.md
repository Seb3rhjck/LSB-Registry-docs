Registry-ID: LSB-RE-20261223-0003-AST-SPEC
Version: REV3-DRAFT
Date: 2026-12-23
Author: Sebastian Ordoñez (Balthier)
Status: FROZEN (2026-12-27). Changes require a new revision.
Canonical-Lang: en
Supplementary-Lang: es, zh (translations follow the frozen English text)
Supersedes: none. REV1 and REV2 are not modified.
Corrections: audit/ERRATA-0003.md
Legal-Framework: LSB-PRIVATE-1.0
Integrity: audit/CHAIN.tsv (SHA-256). No hashes are stored in this document.

# LSB-RE-20261223-0003-AST-SPEC
## Abstract Semantic Model v3 for LayerStylesBase

## 1. Scope

This revision defines the .lsb binary format and the compile-time semantics applied by lyc2lsb to .lyc source. It fixes the value encodings and structural defects listed in ERRATA-0003. REV1 and REV2 remain unchanged as historical records.

## 2. Compile-time rules

R1 Static variables. Every referenced name must be declared. Undeclared names are errors.
R2 No cascade. There is no specificity. The last rule for a property wins.
R3 Units. 1em = 1rem = 16px. Length units are px, vw and vh. Percent is a separate type.
R4 Color. uint24 RGB, no alpha, no strings at runtime.
R5 Loops are unrolled at compile time. 1 <= count <= 256.
R6 Layers keep their nesting. The nesting is encoded with LAYER_END markers (section 4). REV1 proposed flattening; that is amended because a flat list cannot be decoded unambiguously.
R7 The string table is immutable, deduplicated, and placed at the end of the file.

## 3. File layout

Header, 6 bytes:
  'L' 'S' 'B' 0x01 node_count (uint16, little-endian)
node_count counts every node, including LAYER_END markers.

Node records, 6 bytes each, in pre-order:
  byte 0: (kind << 4) | variant
  bytes 1-2: name_id (uint16, little-endian); 0xFFFF means no name
  bytes 3-5: value (uint24, little-endian)

String table, at end of file:
  count (uint16, little-endian)
  offset[count] (uint16, little-endian), relative to the start of the data area
  data: UTF-8 strings, each terminated by 0, in id order

name_id values are local to the file. They are assigned in order of first appearance during pre-order traversal.

## 4. Node kinds

0x1 LAYER. variant 0. name_id is the layer name. value is 0. Children follow and the layer is closed by a LAYER_END.
0x2 RULE. variant is the rule type (section 5). name_id is the property name. value is the resolved value (section 6).
0x3 LAYER_END. variant 0. Closes the most recently opened LAYER. name_id 0xFFFF, value 0.

Never present in a .lsb file: LOOP and EXPR. Loops are unrolled and expressions are evaluated before emission.

## 5. Rule types (variant)

0x01 color
0x02 length
0x03 angle
0x04 percent
0x05 time
0x06 number
0x00 and 0x07-0x0F are reserved. A compiler must not emit them.

## 6. Value encodings

Color: value = R | (G << 8) | (B << 16). Bytes are R, G, B in little-endian order. #3498db -> 0xDB9834. Three-digit colors expand each digit (#f00 = #ff0000).

Length: value = ((v & 0xFFFFF) << 4) | unit, where v is a signed 20-bit integer (-524288..524287). Units: 0 = px, 1 = vw, 2 = vh. em and rem are converted to px at compile time. Examples: 16px -> 0x000100; 16em -> 0x001000; -1px -> 0xFFFFF0.

Angle: value = centidegrees, in 0..35999. value = round(degrees * 100) mod 36000. Negative angles wrap. Example: 45.5deg -> 4550 -> 0x0011C6.

Percent: p is a fraction in [0, 1]. value = floor(p * 16777215 + 0.5). Example: 50% -> 8388608 -> 0x800000. 100% -> 0xFFFFFF. Values above 100% are errors.

Time: integer milliseconds, 0..16777215. Unit suffixes are not part of this revision.

Number: unsigned integer, 0..16777215.

Any value outside its range is a compile error.

## 7. Expressions (cal)

Grammar:
  expr    := term (('+' | '-') term)*
  term    := unary (('*' | '/') unary)*
  unary   := '-' unary | primary
  primary := integer | '(' expr ')' | idx() | progress()
           | sin(expr) | cos(expr) | sqrt(expr) | pow(expr, expr)

Evaluation uses 64-bit signed integers. Operands must lie within +/-2^31. Division truncates toward zero. Division by zero is an error.

idx(): zero-based index of the current loop iteration. Outside a loop it is 0.
progress(): floor(idx * 1000 / count), range 0..999. It is 0 when count is 1.
sin(x), cos(x): x is an integer in degrees. The result is round(sin(x) * 1000), range -1000..1000.
sqrt(x): floor of the square root. x must be >= 0.
pow(a, b): b must be >= 0. Overflow beyond +/-2^31 is an error.

The final result of a rule must lie in 0..16777215 after evaluation, or it is a compile error.

## 8. Reference example: mandala

Input (es): capa root { regla color: #FF0000; bucle 3 { capa item { regla rotate: cal(120 * idx()); } } }

Emitted node sequence (14 nodes):
  1  LAYER    "root"    implicit top-level container
  2  LAYER    "root"
  3  RULE     color     0x01  0x0000FF
  4  LAYER    "item"
  5  RULE     rotate    0x06  0x000000
  6  LAYER_END
  7  LAYER    "item_1"
  8  RULE     rotate    0x06  0x000078
  9  LAYER_END
  10 LAYER    "item_2"
  11 RULE     rotate    0x06  0x0000F0
  12 LAYER_END
  13 LAYER_END          closes "root"
  14 LAYER_END          closes the implicit top-level container

The values 0, 120 and 240 are the expected results of the cal expressions for idx = 0, 1 and 2. The es, en and zh sources must produce byte-identical files.

## 9. Implementation status

Implemented in lyc2lsb 0.2: lexing, parsing, unrolling, cal evaluation, color, number, and the string table.
Not implemented: LAYER_END emission, angle, length, percent and time encodings.
The golden file for the mandala must be regenerated after LAYER_END is implemented, and that regeneration must be recorded as a new registry entry.

## 10. Summary of changes from REV2

1. Angle and Length encodings are defined. The REV1 examples for them were invalid.
2. Percent encoding is defined with explicit rounding.
3. The rule-type table is confirmed: color 0x01 to number 0x06.
4. LAYER_END is added and R6 is amended.
5. Header and string-table offset rules are stated explicitly.
6. The mandala node count is 14, not 7 or 9.

## 11. Language

The English text is canonical. Spanish and Chinese are supplementary translations. If they differ, the English text prevails.
