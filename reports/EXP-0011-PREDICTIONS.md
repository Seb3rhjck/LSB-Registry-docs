# EXP-0011 predictions (R4, registered before the WebAssembly run)

Question: do the native and WebAssembly builds of the same core produce byte-identical framebuffers?
Input: exp/out/r_b2_10.bin. Camera center raw: 8388464, 0. Cull mode: 1.

Native baseline (recorded before the WebAssembly run):
- zoom 4:  draws 6561,  culled 4, lit 319, max_depth 10, hash be255198
- zoom 16: draws 2187,  culled 6, lit 366, max_depth 10, hash 019411bc
- zoom 64: draws 729,   culled 8, lit 246, max_depth 10, hash 259eea54

Predictions:
- R4a: WebAssembly hash equals the native baseline for zoom 4, 16, 64.
- R4b: all statistics (draws, culled, lit, max_depth, pushes) are equal.
- R4c: the WebAssembly module contains no imports (no libc, no clock).

Decision rule: R4a and R4b required. If they fail, the first differing statistic identifies the operation to inspect (division, rounding, or table lookup).
Status: REGISTERED
