---
title: go-flake-hunter
date: 2026-12-30 00:56:07 +00:00
tags:
  - emrelab
  - GitHub Actions
draft: false
repo: https://github.com/emrelab/go-flake-hunter
marketplace: https://github.com/marketplace/actions/go-flake-hunter
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `go-flake-hunter` is a tool that automatically reproduces flaky Go tests by identifying test order, repetition, parallelism, and environment variables causing failures. It creates deterministic or probabilistic witnesses of the flakiness, captures evidence of data races or unintended state changes, and provides means to generate and run regression tests based on these findings.
---


Version updated for **https://github.com/emrelab/go-flake-hunter** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/go-flake-hunter) to find the latest changes.

## Action Summary

`go-flake-hunter` is a tool that automatically reproduces flaky Go tests by identifying test order, repetition, parallelism, and environment variables causing failures. It creates deterministic or probabilistic witnesses of the flakiness, captures evidence of data races or unintended state changes, and provides means to generate and run regression tests based on these findings.

## What's Changed

`go-flake-hunter v0.6.0` adds an isolated one-command demo, an opt-in experimental binary-reuse mode for large immutable hunts, and fixes across test discovery, runner parity, verification evidence, `GOFLAGS` handling, and the GitHub Action.

- **One-command demo (`go-flake-hunter demo`)**: runs a real `hunt --fast=false` and `replay -n 2` against a self-contained flaky test in an isolated temporary directory without modifying your project, reading your baseline, inheriting `GOENV`/`GOWORK`/`GOFLAGS`, or leaving files in the persistent `testbin` cache.
- **Experimental `--assume-immutable-source` (`hunt`-only, requires `--fast`)**: opt-in mode that reuses each package's compiled test binary within a single hunt in a private temporary directory (cleaned up on exit or cancellation). Any source or build-input change during the hunt — including files mutated by tests themselves — can produce stale results.
  - Measured on Apple M4 (5 alternating warm runs, `--budget 1000 --jobs 4`): Demo Shop `7.52s → 3.23s` (**2.33×**, `go test -c` `195 → 13`); 100-test parallel fixture `26.07s → 8.79s` (**2.97×**, `go test -c` `313 → 1`). These speedups apply **only** to the opt-in experimental mode; default `--fast=true` wall time is unchanged (`7.52s → 7.55s`) because `go test -c` dominates.
- **Discovery and verification correctness**: structured `go test -json -list` separates `TestMain` exits (`package-failed`, exit 7) from real build failures (`build-failed`, exit 6), rejects truncated streams as incomplete, keeps valid `func TestMain(t *testing.T)` tests, preserves `suspected` evidence on interrupted or budget-stopped verifications, and reports `domain.RunBuildFailed` in JSON `packages`.
- **Runner parity and `GOFLAGS` compatibility**: `Count > 1` panics/`os.Exit` never turn earlier passing rounds into failures; non-empty `spec.Env` delegates to `Exec`; unavailable binary cache falls back safely to `Exec`; `GOFLAGS` `-tags` parsing matches Go's `tagsFlag.Set`; `facts.Scan` matches `isTestFunc("T")` for `type T = testing.T` alias chains and rejects ambiguous mixed-clause duplicates.
- **GitHub Action and CI reliability**: default run budget aligned to `1000` (10m wall-clock limit retained) so Demo Shop completes cleanly instead of hitting exit 4; multiline `FS_PATHS` fixed under Bash 3.2 `set -u`; `FS_FORMAT` sanitized; `sarif` output emitted only after the file exists; Windows `.exe` source-build fallback fixed; PR CI concurrency cancellation added and redundant `internal/cli/...` repeat step removed; `self-hunt` budget raised to `1500`.
- **CLI and Markdown UX**: removed bogus `go test` placeholder from `--fast` help, aligned `--debug` in top-level help, and qualified cross-binary polluter names with a `witness | cross-binary` row in Markdown reports.

Go 1.26 or newer (prebuilt binaries with checksums and SBOMs are attached below):

```sh
go install github.com/emrelab/go-flake-hunter/cmd/go-flake-hunter@v0.6.0
```

```sh
go-flake-hunter demo
go-flake-hunter hunt ./...
```

- Zero external Go module dependencies retained.
- Existing CLI, JSON (`go-flake-hunter/v2`), SARIF 2.1.0, and capsule contracts remain backward compatible.

