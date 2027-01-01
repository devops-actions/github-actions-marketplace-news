---
title: GDrive to GitHub Sync
date: 2027-01-01 18:27:31 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.4.3
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action synchronizes files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into any GitHub repository. It uses SHA256-pinned `rclone`, hardened archive extraction, AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to ensure zero-trust data transfer. The action supports both key-based authentication with JSON keys and Workload Identity Federation (WIF) for GCP without JSON keys. It can be used as a composite action in workflows to automate synchronization tasks efficiently.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.4.3**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

This GitHub Action synchronizes files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into any GitHub repository. It uses SHA256-pinned `rclone`, hardened archive extraction, AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to ensure zero-trust data transfer. The action supports both key-based authentication with JSON keys and Workload Identity Federation (WIF) for GCP without JSON keys. It can be used as a composite action in workflows to automate synchronization tasks efficiently.

## What's Changed

## What's New in v1.4.3

`v1.4.3` is the final hardening patch from the three-party blind security audit (1 P1 + 6 P2 + 3 P3, PR #12). It is 100% backwards-compatible with `v1.x` callers and ships with zero changes to `action.yml`, `src/`, or `SECURITY.md` relative to the frozen runtime commit `e5d439cb855bd7db713566d3d17bfb35af8f54bd`.

### Security Hardening
- **TAR sparse blocking, global PAX record cap & exception mapping**: Adds `MAX_TAR_TOTAL_PAX_RECORDS = 4096` (keeping per-header `MAX_TAR_PAX_RECORDS = 1024`). Intercepts PAX `GNU.sparse.*` keys **before** invoking CPython `super()._proc_pax()` and overrides `_BoundedTarInfo._proc_sparse()` (legacy GNU type `S`) to fail closed immediately with `UNSUPPORTED_ARCHIVE`. Maps `(ValueError, OverflowError, TypeError, IndexError)` from `super()._proc_pax()` and `super()._proc_gnulong()` cleanly to `CORRUPT_ZIP`.
- **`_BoundedXZStream` strict EOF & concat safety**: Fails closed with `CORRUPT_ZIP` on 0-byte `.xz` files and truncated single or concatenated streams (including a truncated first stream concatenated with a secret-bearing second stream). Preserves `self._pending = self._decomp.unused_data + self._pending` across stream transitions so non-zero trailing garbage cannot exit silently.
- **Tightened uppercase template-wrapping exemption**: Keeps pure uppercase letter/underscore identifiers (`^[A-Z][A-Z_]{1,63}$`) exempt, while mixed alphanumeric uppercase tokens (`^[A-Z][A-Z0-9_.-]{1,63}$`) are exempt only via placeholder phrases or >=2 strictly allowlisted env/version segments with no length->=12 mixed alphanumeric random segments (shared with `URL_BASIC_AUTH`). Wrapped high-entropy uppercase secrets (e.g. `<Q7M2...>`, `${Q7M2...}`) remain blocked. Also preserves trailing `}`/`}}`/`)` on `GENERIC_ASSIGNMENT_RE` captures when followed by a clean boundary (fixing `client_secret=${OAUTH2_CLIENT_SECRET}` while keeping suffixed values blocked).
- **Deterministic non-backtracking `.gdrive-sync-ignore` glob matcher**: Adds `MAX_IGNORE_GLOB_LEN = 256` and replaces backtracking regex translation with `_LinearGlobMatcher` (segment-level DP for `**`, two-pointer greedy matching per segment for `*`/`?`/`[...]`, strict load-time `[...]` validation rejecting unclosed `[`, empty `[]`/`[!]`, and reversed ranges like `[z-a]`).
- **Corrupt `bzip2` ZIP mapping, direct GZIP header scan & `is_zip_like_fileobj()` deadlines**: Wraps only `zf.open(info)` and `src.read(...)` (never sink `dst.write(...)`) to map `OSError` (e.g. corrupt method 12 `bzip2`) to `CORRUPT_ZIP`. Scans RFC 1952 `FEXTRA`/`FNAME`/`FCOMMENT` header fields directly inside `_scan_tar_or_gzip_fileobj()` on `gz` streams. Adds `check_deadline(deadline)` before `zipfile.is_zipfile(fh)` and every 256 iterations in EOCD, LFH, and CD candidate loops.
- **Bounded workflow API paging & AI Markdown defusing**: Replaces unbounded `--paginate` `capture_output=True` calls in `examples/caller-mobile-auto.yml` and `.github/workflows/check-rclone-update.yml` with bounded `select` + `os.read` pagination loops (`timeout=30`, max 10 pages, 512 KiB PR-comment metadata cap / 256 KiB open-issue cap, `--jq` stripping comment bodies). Defuses Markdown images (`[image omitted: alt]`) and links (`text (link stripped)`) before `^::` and `@` neutralization.

### Bug Fixes
- **Nested uncompressed `.tar` inside `.tar.bz2`/`.tar.xz` on private/debug runs**: Passes explicit `compression="none"` from `_inspect_spooled_stream()` and `_scan_embedded_container_range()` into `_scan_tar_or_gzip_fileobj()` so inner uncompressed `.tar` streams never re-infer outer `.bz2`/`.xz`/`.gz` suffixes from `rel_disp`.

### Verification & Supply Chain
- **Frozen runtime commit**: `e5d439cb855bd7db713566d3d17bfb35af8f54bd` (`main` dual-arch CI Run `#52997675357`, OpenSSF Scorecard Run `#52997675365`).
- **Test matrix**: `ruff`, `mypy` (12 source files), `actionlint v1.7.12`, SHA-256-verified `zizmor v1.34.0` (0 findings; 6 ignored, 23 suppressed), `ShellCheck` (9 scripts), **87 Python tests** (**79%** line coverage, 0 skipped on dual-arch Linux CI), Shell suites, and live `rclone v1.76.1` `:local:` filter tests on both `ubuntu-latest` (`amd64`, 16 MiB single-pass `58.1 MB/s`) and `ubuntu-24.04-arm` (`arm64`, `41.0 MB/s`).

### Explicit Boundaries & Notes
- **GZIP `FHCRC`**: Structured RFC 1952 header parsing skips the 2-byte `FHCRC` field length without verifying its CRC16 checksum.
- **`.xz` decoder memory cap**: Streams requiring more than `64 MiB` (`MAX_LZMA_MEMLIMIT`) fail closed with `SIZE_CEILING_EXCEEDED`; recompress `xz -9` / >=64 MiB-dictionary archives with `xz -6` if needed.
- **`RUNNER_TOOL_CACHE` isolation**: Job-private `0700` temp directories protect against other OS users, not against mutually untrusted concurrent jobs running as the same UID on a shared self-hosted runner.
- **Post-release reusable-workflow pin**: `examples/caller-reusable.yml`, `examples/caller-mobile-auto.yml`, and the reusable-workflow line in `llms.txt` remain pre-release `@v1.4.3` placeholders until pinned to the published `v1.4.3` release commit SHA.
- **Pending live online E2E**: Automated CI covers offline mocks plus real `rclone v1.76.1` `:local:` tests; live online end-to-end verification against real GCP WIF (`gdrive_access_token`) and Google Shared Drives (`gdrive_team_drive_id`) remains pending manual maintainer execution in the `e2e-sandbox` environment.

