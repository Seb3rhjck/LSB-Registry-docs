# EXP-0015 predictions (in-process render time; registered before measuring)

Purpose: measure render time alone, excluding process start, file I/O and Node startup.
Method: native wrapper times lsb_render with CLOCK_MONOTONIC and prints to stderr. The core is not modified and contains no timers. The harness times the render call with performance.now() and prints to stderr. Hash lines on stdout are unchanged, so EXP-0012 and EXP-0013 comparisons remain valid.
Inputs: seeds 1, 50, 100, 150, 200 (as EXP-0014). Camera first leaf, zoom 4, cull 1. Median of 20 renders each.

Predictions:
- R1: native render < 15 ms for every seed.
- R2: wasm render (Node) < 60 ms for every seed.
- R3: wasm render / native render between 1.5 and 10.
- R4: render time grows with pushes, not with the file size.

Decision rule: the in-process numbers replace the process-level numbers as the render baseline. If R1 or R2 fail, the numbers are recorded as they are.
Status: REGISTERED
