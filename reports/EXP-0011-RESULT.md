# EXP-0011 result (R4: native and WebAssembly equality)

Predictions: reports/EXP-0011-PREDICTIONS.md (registered before the WebAssembly run)
Input: exp/out/r_b2_10.bin, camera raw 8388464, 0, cull=1.
Tools: clang 21.1.8 (native and --target=wasm32), Node.js (harness.js) for execution.

Observed (sh exp/reader/run_r4_compare.sh):
- zoom 4:  native == wasm (err 0, draws 6561, culled 4, lit 319, max_depth 10, pushes 9847, hash be255198)
- zoom 16: native == wasm (err 0, draws 2187, culled 6, lit 366, max_depth 10, pushes 3289, hash 019411bc)
- zoom 64: native == wasm (err 0, draws 729, culled 8, lit 246, max_depth 10, pushes 1105, hash 259eea54)

Results:
- R4a CONFIRMED: hashes equal at zoom 4, 16, 64.
- R4b CONFIRMED: all statistics equal.
- R4c CONFIRMED in practice: the module instantiates with an empty import object ({}). Symbol inspection with wasm-objdump is PENDING (tool not installed).

Scope limits:
- Demonstrated for one input file and three cameras. Not a general property until more inputs are tested.
- Pixel equality is demonstrated. Correct on-screen display in a browser is NOT demonstrated; that belongs to the demo.

Status: CONFIRMED (scope as above)
