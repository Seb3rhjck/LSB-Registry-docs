Registry-ID: LSB-RE-20261227-0005-AST-SPEC
Version: REV5-DRAFT
Date: 2026-12-27
Author: Sebastian Ordoñez (Balthier)
Status: FROZEN (2026-12-27). Changes require a new revision.
Canonical-Lang: en
Supplementary-Lang: es, zh (translations follow the frozen English text)
Amends: REV1 §4 and §9 (runtime animation excluded; node pool limit). REV3 and REV4 are unchanged.
Binary format: unchanged from REV3 and REV4.
Corrections: audit/ERRATA-0003.md
Legal-Framework: LSB-PRIVATE-1.0
Integrity: audit/CHAIN.tsv (SHA-256). No hashes are stored in this document.

# LSB-RE-20261227-0005-AST-SPEC
## Language, limits and frames for fractal composition and portable reading

## 1. Scope

REV5 changes the source language and the compile-time limits. It does not change the binary format. A file valid under REV4 is valid under REV5. The golden file for the mandala remains valid.

## 2. Named loop indices

Syntax:
  en: loop <count> as <name> { ... }
  es: bucle <count> como <name> { ... }
  zh: 循环 <count> 为 <name> { ... }

Inside the body, idx(<name>) returns the zero-based iteration index of that loop, bounded by its count. idx() without an argument returns the innermost loop index, as before. Names must be unique among enclosing loops.

## 3. Modules (compile-time expansion)

  en: module <name> { ... }   and   use <name>;
  es: modulo <name> { ... }   and   usar <name>;
  zh: 模块 <name> { ... }     and   使用 <name>;

A module is a reusable block of statements. A use statement inserts a copy of the block at that point. Expansion happens in the parser, before unrolling. A module may use named indices of enclosing loops and may use other modules. Recursive use is a compile error. The binary contains no reference nodes.

## 4. Memory budgets

This revision amends REV1 §9. The two budgets below apply to different artifacts.

4.1 Compiler (lyc2lsb). Runs on a development host. Measured on the build host (64-bit, clang 21.1.8):
- sizeof(Node) = 24 bytes; sizeof(Token) = 24 bytes.
- Internal node pool at 4096 nodes = 96 KiB (measured).
- Internal node pool at 16384 nodes = 384 KiB (calculated; to be measured).
- Token array at 16384 tokens = 384 KiB (calculated; to be measured).
The compiler is not required to fit in 64 KiB. Its limits are the node and token counts in §4.3.

4.2 Reader (runtime). Must fit in 64 KiB of data memory, excluding code. The reader does not load the node array. It validates and renders in a single streaming pass, keeping only:
- the layer stack, at most 32 levels;
- the offsets of the string table, at most 256 entries (512 bytes); names are not needed to render and are never copied;
- the frame durations of the current animation, at most 256 entries (1 KiB).
Its memory does not grow with the size of the file, so it supports any file within the format limit of 65535 nodes (REV3 §3).

4.3 Node and token limits. Compiler only:
- internal node pool: 16384 nodes;
- tokens per source file: 16384;
- total unrolled statements per compilation: 16384.
The format limit of 65535 nodes per file is unchanged.

4.4 Depth estimates. For a three-way subdivision with two rules per leaf, the node count at depth d is approximately 5·3^d − 1, excluding the two root containers (4 nodes). Depth 6 fits 4096 nodes; depth 7 fits 16384; depth 8 fits 65535. The compiler's count is authoritative.

## 5. Frame animation (amends REV1 §4)

REV1 excluded runtime animation. REV5 replaces that exclusion with precomputed frames.

A frame sequence is written as a loop with a named index. Its body is one layer named frame, containing a duration rule and any rules computed from progress() or idx():

  loop 8 as f { frame { regla time duration: 125ms; regla rotate: cal(45 * idx(f)); } }

The compiler produces layers frame_0 through frame_7, in order, with their values computed at compile time. Frame durations are integer milliseconds (REV4 §4).

The reader computes nothing. It displays frame_k while the elapsed time lies within the duration of frame_k, then moves to frame_(k+1), wrapping to frame_0 after the last frame. Choosing a frame by elapsed time is display logic. The same file yields the same frame sequence on every platform.

## 6. Portable reader

One reader implementation in C serves two targets:
- native: a command-line program;
- web: the same source compiled to WebAssembly (wasm32, linked with wasm-ld), with a thin JavaScript layer that provides the canvas and the clock.

The reader performs the validation of validator/lsb_validate.c and renders color, length, angle, percent, time and number rules. Both targets must select the same frame for the same elapsed time. This is a tested requirement.

## 7. Tests required before the limits are raised

1. Named indices: a two-level pattern whose values are calculated by hand before the run.
2. Modules: a file with a module expands to output byte-identical to the manually inlined equivalent.
3. Frames: eight frames produce frame_0 through frame_7 in order, with the declared durations.
4. Node limit: a generated file below 16384 nodes compiles; above the limit, compilation fails with a clear error.
5. Reader parity: native and wasm builds select identical frames for a set of elapsed times.

## 8. Language

The English text is canonical. Spanish and Chinese are supplementary translations. If they differ, the English text prevails.
