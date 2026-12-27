# EXP-0013 predictions (registered before running)

Question: is native == wasm32 for a random sample of valid inputs, not only for hand-chosen ones?
Generation: seed s = 1..200. For each seed, awk draws d in 1..10, f in 2..5, s in 0..359, rejecting any combination with f^d > 65536. Files are produced by exp/gen_b2.c.
Test: camera at the first leaf (reader "first"), zoom 4, cull = 1. Compare the full output line (statistics and hash).

Predictions:
- P1: 200 of 200 pairs are identical.
- P2: no input produces an empty image (lit > 0 for all).
- P3: max_depth equals d for all inputs.

Decision rule: P1 is required to extend R4 to random inputs. Any failure is recorded with its seed, its parameters and both output lines. The failing seed is reproduced before any conclusion. No failure is discarded.
Status: REGISTERED
