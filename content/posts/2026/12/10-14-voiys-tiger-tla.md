---
title: Setup & Run tiger-tla
date: 2026-12-10 14:43:25 +00:00
tags:
  - voiys
  - GitHub Actions
draft: false
repo: https://github.com/voiys/tiger-tla
marketplace: https://github.com/marketplace/actions/setup-run-tiger-tla
version: v0.10.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `ttla` action is a fast, single-binary tool that allows users to run existing TLA+ and PlusCal specs without Java. It maintains compatibility with `tla2tools.jar`, supports reading various files and modules, and provides features like diff-only counterexamples, trace validation, and GPU acceleration for safety checks.
---


Version updated for **https://github.com/voiys/tiger-tla** to version **v0.10.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-run-tiger-tla) to find the latest changes.

## Action Summary

The `ttla` action is a fast, single-binary tool that allows users to run existing TLA+ and PlusCal specs without Java. It maintains compatibility with `tla2tools.jar`, supports reading various files and modules, and provides features like diff-only counterexamples, trace validation, and GPU acceleration for safety checks.

## What's Changed

Wave 29: Soundness & FuzzTLA conformance hardening (0 disagreements across 485 compared FuzzTLA samples against Java TLC), Apple Silicon Metal 3.1 GPU indirect multi-wave & quotiented single-pass BFS (up to **240.8M states/s** on Apple M4 Max), AOT C-backend 8-worker scalability fix (**2.66× faster** than default on `PaxosCommit`), incremental `--cache`, automatic symmetry & POR, and a new CPU record (**3.46 s** / **227 MB** on the 12-model `tlaplus/Examples` suite).

### Highlights

- **FuzzTLA Differential Conformance (0 Disagreements vs Java TLC):**
  - Fixed all 6 findings from the `tlaplus/model-checker-hardening` upstream audit (`F1`–`F6`) plus lazy evaluation of `Apalache`, `Variants`, and `Option` default arguments (`VariantGetOrElse`, `OptionGetOrElse`, `VariantFilter`, `FunAsSeq`, `Repeat`, `Gen`).
  - Verified against upstream FuzzTLA `68911d65` / Java TLC `ee917f6` on an 8-vCPU Linux VM (500-sample campaign, systemd 1024 MB cap): **485 / 485 agree**, **0 disagreements**, **0 wrong verdicts**, **10.5× faster** than Java TLC (50 s vs 8m 46s summed worker time).
- **Soundness & Correctness Gates:**
  - Every backend (`--symbolic=ic3`, `--prove`, `--gpu`, `--aot`, `--por`, `--cache`) explicitly checks all configured invariants, temporal properties, constraints, and action constraints before reporting green, or transparently falls back to the general engine.
  - Strict `--trace` observation verification (exact initial-state deduplication and partial-observation handling) and AST-metadata-keyed `--cache` invalidation.
- **CPU Benchmarks — Bucket 1A/1B (8-vCPU AMD EPYC Linux VM, 8 Workers, 3/3 Correctness Gates):**
  - **`3.46 s`** / **`227 MB`** across all 12 `tlaplus/Examples` models (`#1` Bucket 1B instant-start, `27.5×` geomean vs Java TLC, lowest peak RAM).
  - **`51.2 ms`** / **`17.2 MB`** on the 5-model Quick Suite (`#1` Bucket 1A).
- **AOT C-Backend (`--aot`) 8-Worker Cache-Line Scaling:**
  - Eliminated false sharing across per-worker structs and shared frontier cursors (`align(64)` cache-line padding, ABI v3), tuned barrier spin and work chunking, and added inline execution for small frontiers.
  - Warm 8-worker AMD EPYC speedups: `PaxosCommit` `1,833.7 ms` → **`297.3 ms`** (**2.66× faster** than default `789.7 ms`), `MCLamportMutex` `278.8 ms` → **`229.4 ms`** (**1.43× faster** than default `329.0 ms`), `Commit` `422.3 ms` → **`33.5 ms`**, `Philosophers` `214.2 ms` → **`35.7 ms`**.
- **Apple Silicon Metal 3.1 GPU BFS — Bucket 3A (Apple M4 Max, 10/10 Exact Parity, Separate from CPU):**
  - Batched GPU-driven indirect multi-wave dispatch, single-pass 32-bit quotiented hash tables, direct MSL expression lowering, and pre-faulted unified memory tables.
  - `Grid4D` (16.8M states): **`65.4 ms`** warm / **`69.7 ms`** cold (**240.8M states/s**, `7.5×` faster than v0.10.0); `Philosophers N=7` (14.3M states): **`150.4 ms`** (**94.8M states/s**); `Commit (10P)` (60.5M states): **`725.4 ms`** (**83.4M states/s**); `PaxosCommit`: **`99.5 ms`** warm; `MCLamportMutex`: **`168.6 ms`** warm.
- **Symbolic, POR, Symmetry & Incremental Caching — Bucket 4A/4B/2B (36/36 Parity):**
  - `SymSafe`: `566.9 ms` → **`4.2 ms`** (`--prove`), `PorDeadlock`: `577.8 ms` → **`5.7 ms`** (`--por`), `Commit (7P)`: `80.1 ms` → **`9.3 ms`** (`--auto-symmetry`), `CacheEdit`: `130.7 ms` → **`5.3 ms`** warm / **`30.5 ms`** edit-pass (`--cache`).
- **Quality & Safety:** `zig build style-check` PASS (`7,703` functions, `15,440` assertions, `2.00/fn`), full Zig & WASM test suites pass (`191/191` site/WASM tests), `gitleaks` 0 leaks.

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


**Full Changelog**: https://github.com/voiys/tiger-tla/compare/v0.10.0...v0.10.1
