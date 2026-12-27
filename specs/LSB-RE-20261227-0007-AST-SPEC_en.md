Registry-ID: LSB-RE-20261227-0007-AST-SPEC
Version: REV7-DRAFT
Date: 2026-12-27
Author: Sebastian Ordoñez (Balthier)
Status: DRAFT (enters audit/ORDER.txt when frozen)
Canonical-Lang: en
Amends: REV6 section 8 (view and rendering). REV1 to REV6 file format unchanged.
Integrity: audit/CHAIN.tsv (SHA-256). No hashes are stored in this document.

# LSB-RE-20261227-0007-AST-SPEC
## View model for pattern rendering

## 1. Pattern extent
The root pattern spans [-128, 128] pattern units on each axis. Units are fixed-point with 16 fractional bits.

## 2. View
A view has three parameters: center (X0, Y0) in pattern units, and zoom Z in pixels per pattern unit. The viewport is 256 x 256 pixels. Default view: center (0, 0), Z = 1.

## 3. Mapping
px = 128 + floor((X - X0) * Z)
py = 128 + floor((Y - Y0) * Z)
A point is drawn only if 0 <= px < 256 and 0 <= py < 256.
floor is the mathematical floor (rounds toward negative infinity), also for negative values. Arithmetic shifts are not used for signed values.

## 4. Exact culling
A subtree whose bounding square of radius R = ceil(L / (f - 1)) lies entirely outside the viewport may be skipped. Skipping is exact: no point of the subtree falls in the viewport. Culling never changes the image.

## 5. Choice of view
A view is valid for a test only if it contains at least one drawn point (non-vacuous). The view used by a registered experiment is recorded with the experiment.

## 6. Limits
- Rendering is exact (REV6 section 8).
- Zoom is bounded by the coordinate width. Rebasing (REV6 section 7) extends it.

## 7. Language
English is canonical. Spanish and Chinese are supplementary translations.
