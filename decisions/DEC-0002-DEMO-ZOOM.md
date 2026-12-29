# DEC-0002: demo zoom range for the scaled sample

Date: 2026-12-28
Context: EXP-0016 (square leaves with scale 1/2). Leaf side in pixels = side * zoom / ONE, so at zoom 16 a leaf is 64 px and at zoom 64 it covers the whole viewport (256 px). Measured: side_min 4, 16, 64, 256 for zoom 1, 4, 16, 64. Rows at zoom 16 and 64 are full frames (lit 16384 and 65536).

Decision: the web demo offers zoom 1 to 4 for the scaled sample. The reader still accepts zoom up to 4096; the limit is a presentation choice, not a format rule.

Reason: at zoom 16 and above the image stops showing the shape of the pattern. Showing it would mislead about what the format draws.

Not decided here: whether leaves should be subdivided or outlined at high zoom. That changes the rendering rule and needs a revision (REV8) with its own experiment.

Status: APPLIED in demo (2026-12-29, commit in LSB repository: "Demo: zoom máximo 4")
