---
title: Setup & Run tiger-tla
date: 2026-12-13 06:42:18 +00:00
tags:
  - voiys
  - GitHub Actions
draft: false
repo: https://github.com/voiys/tiger-tla
marketplace: https://github.com/marketplace/actions/setup-run-tiger-tla
version: v0.12.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The tiger-tla GitHub Action enables users to run TLA+ and PlusCal specs without Java, providing a fast, single-binary alternative to tla2tools.jar. It supports reading existing TLA+ files, PlusCal algorithms, modules, properties, and symmetry sets, and offers features like readable counterexamples, compatibility with large specs, and support for editors and coding agents. The action can be installed via prebuilt binaries or Nix, and provides quickstart commands to check specs, validate traces, prove invariants symbolically, and more.
---


Version updated for **https://github.com/voiys/tiger-tla** to version **v0.12.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-run-tiger-tla) to find the latest changes.

## Action Summary

The tiger-tla GitHub Action enables users to run TLA+ and PlusCal specs without Java, providing a fast, single-binary alternative to tla2tools.jar. It supports reading existing TLA+ files, PlusCal algorithms, modules, properties, and symmetry sets, and offers features like readable counterexamples, compatibility with large specs, and support for editors and coding agents. The action can be installed via prebuilt binaries or Nix, and provides quickstart commands to check specs, validate traces, prove invariants symbolically, and more.

## What's Changed

### Highlights

- **Embeddable `libtiger_tla` library split (Zig, C11, C++17, Rust/Go FFI, and zero-import WASM):**
  - Narrowed `@import("tiger_tla")` (`src/root.zig`) to a clean public facade separated from private engine internals (`tiger_tla_internal`) and CLI/editor tooling (`ttla`). Added portable vs native SDK build profiles (`-Dsdk-profile=portable|native`, `-Dsdk-threads`, `-Dsdk-jit`, `-Dsdk-metal`, `-Dwasm-optimize`), shared libraries (`zig build sdk-shared` with ABI-major soname/install-name and strict 20-symbol `tiger_tla_*` visibility), relocatable `pkg-config` (`tiger_tla.pc`), Linux glibc SDK release tarballs (`x86_64`/`aarch64-linux-gnu`), and a Nix `sdk` flake output.
  - Added in-memory multi-module virtual workspaces (`Workspace.modules` for `EXTENDS`/`INSTANCE` with zero ambient filesystem access), reusable prepared `Model` handles backed by infallible `ReuseSnapshot` rollback, cooperative cross-thread `Control` cancellation, and enforced fail-closed `Limits.max_states` and `Limits.max_bytes` (`status: "state_limit"` / `"memory_limit"`, exit `24`).
- **Online stepwise trace oracle (`TraceSession`) for deterministic simulation testing (DST):**
  - `Model.startTraceSession` / `tiger_tla_session_{create,push,finish,reset,free}_v1` / `wasm_session_*_v1` validate each simulator transition online with an exclusive `Model` lease (`error.Busy` / `TIGER_TLA_V1_BUSY`), clearing per-step JSON buffers while retaining engine capacities across `reset()`.
  - Included live multi-module leader-lease simulator demo (`zig build dst-demo`): **2,000 seeds × 10 steps (22,000 online pushes) in `375 ms` (`17.0 µs/push`, `58.7k pushes/s`, `0 KiB` RSS delta)** with exact step-level divergence diffs on injected quorum bugs.
  - Prepared batch trace validation (`zig build bench-embed`, 3-module spec, 4-vCPU Linux `ReleaseSafe`): **10,000 traces in `434 ms` (`43.4 µs/trace`, `0 KiB` RSS delta)** — `41×` faster than subprocess `ttla --trace` and `17×` faster than one-shot preparation.
- **Ready-to-use C++17 and JS/TS wrappers:**
  - Header-only C++17 RAII wrapper ([`include/tiger_tla.hpp`](include/tiger_tla.hpp)) shipped alongside `include/tiger_tla.h` in `zig build sdk`, release tarballs, Homebrew, and Nix.
  - Minimal zero-import WebAssembly core (`zig build wasm-core`, `tiger-tla-core.wasm`, `~0.89 MiB` gzipped, `0` host imports, `13` exports; `2,000` online pushes in `23.7 ms` in Node.js) bundled with a zero-dependency ES module + TypeScript declarations (`sdk/js/tiger-tla-core.{mjs,d.ts}`).
- **Host safety & verification:**
  - Verified on Linux (`ReleaseSafe` + `Debug`): `style-check` (`2.01` asserts/fn), full 6-target Debug unit test suite (`0` leaks, including `FailingAllocator` OOM injection and 4-thread independent-model concurrency), `gcc`/`g++`/`ASan+UBSan` via `pkg-config`, POSIX `embed_host_safety` (`sigaltstack` + `SIGUSR1` + stdio 0-leak + cross-thread cancel), Rust FFI, pinned Go cgo (`runtime.Pinner`), standalone downstream Zig `zig fetch` package consumer, TLA+ formal check of the `TraceSession` lifecycle (`61` distinct states, `7` invariants, `0` violations), and live Node.js `tiger-tla-core.mjs` execution.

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


**Full Changelog**: https://github.com/voiys/tiger-tla/compare/v0.11.1...v0.12.0
