# EXP-0007 predictions (registered before the prototype reader)

Question: with LOD culling and a static stack, is per-frame work bounded by the screen, independent of depth?
Setup: B2 plus scale per level; threshold 1 px; viewport 256x256 for the first run.

- R1: at a fixed zoom Z, draws per frame are the same (within 2x) for d = 10 and d = 20.
- R2: the maximum stack depth reached is ceil(log3(Z * 256)), and is at most 32 for Z <= 3^20.
- R3: dynamic allocations during rendering = 0.
- R4: native and WebAssembly builds produce byte-identical framebuffers for the same file and viewport.
- R5: without LOD, draws equal f^d (control).

Decision rule: if R1 to R4 hold, the reader design (static stack, LOD, integer trigonometry) is the base of REV6. If R1 or R4 fail, the design changes before REV6 is written.

Status: REGISTERED
