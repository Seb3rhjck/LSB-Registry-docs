Registry-ID: LSB-RE-20261227-0006-AST-SPEC
Version: REV6-FROZEN
Date: 2026-12-27
Author: Sebastian Ordoñez (Balthier)
Status: FROZEN (2026-12-27). Changes require a new revision.
Canonical-Lang: en
Supplementary-Lang: es, zh (after freezing)
Amends: REV1 §4 (runtime expansion of REC, bounded), REV1 §9 (reader memory). REV3, REV4, REV5 unchanged.
Corrections: audit/ERRATA-0003.md
Integrity: audit/CHAIN.tsv (SHA-256). No hashes are stored in this document.

# LSB-RE-20261227-0006-AST-SPEC
## Self-similar templates and bounded reader

## 1. Scope

REV6 adds the REC node (kind 0x5) for self-similar patterns, expanded by the reader with a static stack. It defines scale, integer trigonometry and the reader memory budget. Variants 0x01 to 0x06 keep their REV3 meaning.

## 2. REC node

Kind 0x5. Name: template name. Value (24 bits):
  bits 0-7   depth d, 0..255
  bits 8-11  fanout f, 1..15
  bits 12-23 angle step s, integer degrees, 0..4095

REC is a container closed by END. Its body contains exactly:
  one RULE color (variant 0x01), at most one RULE scale (variant 0x07).
Any other node in the body is a compile error. REC cannot nest in REC.

## 3. Scale (variant 0x07)

Value is Q0.24: value = round(s * 2^24), with 0 < s <= 1. Valid range 1..16777216 is invalid; use 1..16777215.
Example: s = 1/3 -> 5592405 (0x555555).

## 4. Expansion semantics

  expand(d, angle, scale):
    if d == 0: draw leaf color at (position, angle) with the accumulated scale
    else for i in 0..f-1:
      expand(d-1, (angle + i*s) mod 360, scale * scale_rule)

Compile-time checks:
- f^d <= 65536 leaves per frame. Otherwise compile error.
- d <= 32 (REV1 nesting limit).

## 5. Integer trigonometry

The reader uses a constant table of 360 integer entries (sin and cos, scaled), written in source. No libm call at run time. The table is a versioned artifact.

## 6. Reader memory budget

- Static stack of 32 entries. Each entry holds level, child index, angle, scale and origin, in fixed-width integers (no pointers, no heap).
- Coordinates use 64-bit fixed point.
- Zero dynamic allocations during drawing.
- Stack depth never exceeds d and never exceeds 32.

## 7. Rebasing (APPROVED 2026-12-27)

When the accumulated scale falls below a threshold, the reader makes the current subtree a new root with depth d-k. Valid only when the REC body is identical at every level (self-similar). Not valid for templates that vary by level. This operation is a view change, not an expression evaluation.

## 8. Limitations

- The fanout, depth and step are constant per REC. Varying by level requires a different format.
- Exact rendering only; no approximation mode is defined. Any future approximation must be a separate declared format.

## 9. Language

English is canonical. Spanish and Chinese are supplementary translations.
