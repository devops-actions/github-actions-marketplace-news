---
title: Setup & Run tiger-tla
date: 2026-12-12 22:40:49 +00:00
tags:
  - voiys
  - GitHub Actions
draft: false
repo: https://github.com/voiys/tiger-tla
marketplace: https://github.com/marketplace/actions/setup-run-tiger-tla
version: v0.11.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `tiger-tla` is a single-binary drop-in replacement for `tla2tools.jar` that allows users to run TLA+ and PlusCal specs without Java. It maintains compatibility with existing files, provides fast startup times, and supports advanced features such as cache reuse, GPU acceleration, and symbolic proving. The action offers tools like LSP server, time-travel debugger, and mutation testing for better development and analysis of TLA+ models.
---


Version updated for **https://github.com/voiys/tiger-tla** to version **v0.11.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-run-tiger-tla) to find the latest changes.

## Action Summary

`tiger-tla` is a single-binary drop-in replacement for `tla2tools.jar` that allows users to run TLA+ and PlusCal specs without Java. It maintains compatibility with existing files, provides fast startup times, and supports advanced features such as cache reuse, GPU acceleration, and symbolic proving. The action offers tools like LSP server, time-travel debugger, and mutation testing for better development and analysis of TLA+ models.

## What's Changed

### Highlights

- **Engine soundness hardening (symbolic, cache, GPU, BFS, reductions, JIT):**
  - **Symbolic & portfolio (`--prove`):** Fixed-point schema domain inference with closure verification, extensional set equality, enum pre-scan & freeze (including record fields), portfolio `ObligationManifest` coverage checks, fail-loud deadlock witness replay, guarded definedness (`CASE`/`CHOOSE`/function application), and nested quantifier domain lockstep.
  - **Cache & checkpoints:** Excluded `-continue` runs from Stage 2 caching and verified-marker publication, bypassed cache on `-loadTrace`/checkpoint/recover/dump runs, hashed `check_buffers` sources plus `fp_index`/`sim_seed`/`sim_aril`/`workers`, bumped cache namespaces (`v2`/`v4`), preserved Stage 1 liveness metadata, and rejected checkpoint save/recover on liveness/graph runs with v2 header validation.
  - **GPU & Metal (`--gpu`, `--gpu-sim`):** Removed the unsound type-invariant tautology shortcut (now proves `D \subseteq S` across domains), added `GpuViolationKind.state_limit` so `max_states` truncation never reports `.ok`, added retry loops on weak MSL CAS (`record_violation`/`visited_insert`) and `@cmpxchgStrong` in `gpu_jit_rt`, switched `HostRuntime` memo tables to lazy per-worker allocation, and added `ASSUME` preflight plus liveness fallback for `--gpu`/`--gpu-sim`.
  - **BFS, symmetry, liveness, POR & JIT:** Fixed `FastFpSet128` `(0,0)` vs `(1,0)` aliasing with explicit `has_zero`, fail-closed `auto_symmetry` on walk-budget truncation + constant-op scan, separated liveness `enabled_bits` from `state_bits`, preserved symmetry quotient non-stutter self-loops in lasso projection, marked `.fcn_apply`/`.field_access` fallible in POR unless totality is proved, and fixed x86_64/ARM64 JIT stack high-water undercount (`.load_or_call_thunk`/`.eval_enabled`) and heterogeneous membership fast-miss errors.
- **Anti-theater DX & CLI parity:**
  - Fail-closed `--vacuity` (`.inconclusive` / exit `24` on check errors, failed probes, or 0-obligation invariants), strict `suite` empty-filter and malformed-observation rejection, honest `mutate` denominator (counting errored/timed-out mutants and splitting oracle vs deadlock/assume kills), empty-trace rejection + `notes`/`ignored`/`ambiguous` surfacing in `--trace`/`conform` CLI & MCP JSON, broadened `--auto-cfg` with 0-property gating, `FileNotFound`-only config lookup, conflicting mode-flag rejection (exit `151`), and `E5014` in `ttla explain 24`.
- **Faster default builds (`build.zig` split):**
  - Default `zig build` now builds only the `ttla` CLI (cutting `ReleaseSafe` CLI builds nearly in half on 4 vCPU, `~15m -> 7m59s`); `zig build sdk` builds `libtiger_tla.a` + `tiger_tla.h` and `zig build dist` builds both for release packaging.
- **Verification:** `1,024/1,024` Debug unit tests (`0` leaks), `158/158` `tlaplus/Examples` parity (`100%`), and TigerStyle compliance (`8,434` functions, `2.02` asserts/fn).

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


**Full Changelog**: https://github.com/voiys/tiger-tla/compare/v0.11.0...v0.11.1
