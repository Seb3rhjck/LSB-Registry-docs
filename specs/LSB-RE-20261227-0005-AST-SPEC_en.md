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

## 4. Node budget

REV1 §9 set the node pool to 4096. REV5 sets the following limits, all fixed at build time:
- internal node pool: 16384 nodes;
- tokens per source file: 16384;
- total unrolled statements per compilation: 16384.
The file limit of 65535 nodes (REV3 §3) is unchanged.

For a three-way subdivision with two rules per leaf, the node count at depth d is approximately 5·3^d − 1, excluding the two root containers (4 nodes). Depth 6 fits 4096; depth 7 fits 16384; depth 8 fits 65535. These are estimates. The compiler's count is authoritative and is recorded in an experiment entry before any large pattern is committed.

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
