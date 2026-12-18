---
title: Setup & Run tiger-tla
date: 2026-12-18 06:57:23 +00:00
tags:
  - voiys
  - GitHub Actions
draft: false
repo: https://github.com/voiys/tiger-tla
marketplace: https://github.com/marketplace/actions/setup-run-tiger-tla
version: v0.14.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The tiger-tla action is a tool that provides fast, one-binary drop-in support for TLA+ model checking. It supports running existing TLA+ and PlusCal files, offers interactive playback of traces, and can prove invariants symbolically or accelerate checks on Apple Silicon GPUs. The main purpose of this action is to provide an efficient, flexible alternative to Java-based TLC for TLA+ verification tasks.
---


Version updated for **https://github.com/voiys/tiger-tla** to version **v0.14.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-run-tiger-tla) to find the latest changes.

## Action Summary

The tiger-tla action is a tool that provides fast, one-binary drop-in support for TLA+ model checking. It supports running existing TLA+ and PlusCal files, offers interactive playback of traces, and can prove invariants symbolically or accelerate checks on Apple Silicon GPUs. The main purpose of this action is to provide an efficient, flexible alternative to Java-based TLC for TLA+ verification tasks.

## What's Changed

### Highlights

- **Soundness, fingerprint hardening & FuzzTLA conformance (`9,763 / 9,763` valid TLC verdicts on a fresh 10,000-module `recursion` FuzzTLA sweep, `0` disputes, `0` panics):**
  - Replaced XOR state-fingerprint accumulation with wrapping `u128` `+%`/`-%` across `src/general_bfs.zig`, `DirectSym` SIMD accumulators, and Tier-2 `src/packed_row.zig`, eliminating the GF(2) linear XOR collision class at zero RAM cost.
  - Made `UNION (SUBSET S)` lazy in `src/stdlib.zig` (resolving large `SUBSET` enumerations such as `UNION (SUBSET (1..27))` cleanly without hitting `subset_enum_max`).
  - Hardened bytecode fold, extrema, and `CHOOSE` matchers (`src/general_ir.zig`) against recursive/bound-variable name shadowing and duplicate `LAMBDA` parameter names, and fixed non-int `x \in DOMAIN seq` type-error parity and `EXCEPT` bounds evaluation order in `src/gpu_lower.zig`.
  - Fixed empty-`Init` bitpack liveness handling (`src/pipeline.zig`, `src/liveness.zig`), short-circuiting of non-variable `WF_v(A)`/`SF_v(A)` subscripts when `A` is false, zero-width symmetry fallback bails (`src/bitpack_ir.zig`, `src/gpu_jit_rt.zig`), and short-circuiting of unprimed `\A` guards containing disjunctions (`src/gpu_lower.zig`, `src/bitpack_infer.zig`).
- **Native AArch64 + x86_64 small-group packed symmetry JIT & witness counting:**
  - Added exact witness-count lowering (`src/gpu_lower.zig`), promoting multi-witness specs (`MCPaxosSmall`, etc.) directly onto the native JIT (**3–5× faster** across 1–8 workers).
  - Added small-group (`|G| <= 24`) exact packed symmetry canonicalization with native leaf/register-clean `SymCanonFn` codegen on **both AArch64 (`src/gpu_jit_a64.zig`) and SysV x86_64 (`src/gpu_jit_x64.zig`)**, speeding up `MCCheckpointCoordination` by **3.4–4.9×** with exact distinct/generated counts.
  - Added pure GPU-IR sequence/`Range(SelectSeq(...))` lowering (`ReadersWriters-4` promoted onto native JIT & Metal GPU) and bounded high-action host-region lowering budgets.
- **Apple Silicon Metal GPU batching & direct action compiler:**
  - Added single-encoder indirect BFS wave batching (`ttla_metal_bfs_batch`, chaining up to 16 ping-pong waves with zero per-wave CPU sync), bipartite SWAR pattern factoring, and direct action compilation (`exec_act_N`) with sound forward `may`/`must` assignment dataflow plus full runtime `asgn` conflict and unassigned-`.next` read guards (`src/gpu_msl.zig`, `src/gpu_metal.zig`, `src/metal_host.m`).
  - Fixed final-wave distinct-state accounting on violation exit (`bfs_advance_indirect`) and removed the dead non-indirect commit bridge (`TCommit-14RM` **~3.6× faster** at ~38 ms warm; `ReadersWriters-4` ~60 ms; `TwoPhase-9RM` ~117 ms with peak GPU table halved).
- **General-tier hot paths & release pipeline:**
  - Accelerated general-tier recursive folds, dyadic rationals, `FoldFunction` domain loops, and parallel scratch epochs (`MCKVsnap` **4–11× faster**, `Huang` **1.6–1.9× faster**).
  - Bundled the statically linked `ttla` CLI inside `linux-gnu` SDK archives for Linux toolchain compatibility and cleaned up npm OIDC publishing in `.github/workflows/release.yml`.

Binaries for macOS, Linux, Windows and WebAssembly.

### Install

**macOS & Linux:**
```sh
curl -fsSL https://raw.githubusercontent.com/voiys/tiger-tla/main/install.sh | sh
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/voiys/tiger-tla/main/install.ps1 | iex
```

All archives include SHA-256 verification via `SHA256SUMS.txt`. Native downloads also bundle the static C library (`libtiger_tla`) and `include/tiger_tla.h`.


**Full Changelog**: https://github.com/voiys/tiger-tla/compare/v0.13.0...v0.14.0
