# EXP-0009 correction (attribution)

Previous explanation (reports/EXP-0009-RESULT.md): "zoom scales the pattern, moving it outside the window".
This was incorrect. The mapping px = W/2 + X*zoom is already a camera at the origin with zoom = pixels per unit.
Actual cause: the view center (origin) contains no leaves at zoom 4 and 64. Zoom 1 contains leaves (lit 692).
Results of EXP-0009 are unchanged. Only the attribution is corrected.
