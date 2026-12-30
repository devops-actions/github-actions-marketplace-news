---
title: GDrive to GitHub Sync
date: 2026-12-30 10:47:07 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.2.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The action automates the synchronization of files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a GitHub repository. It uses SHA256-pinned `rclone`, enhanced archive extraction, AI rules-file protection, secret scanning, two-phase snapshot deletion, and idempotent PR delivery to ensure data integrity and security during the synchronization process.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.2.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

The action automates the synchronization of files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a GitHub repository. It uses SHA256-pinned `rclone`, enhanced archive extraction, AI rules-file protection, secret scanning, two-phase snapshot deletion, and idempotent PR delivery to ensure data integrity and security during the synchronization process.

## What's Changed

## What's New in v1.2.1

`v1.2.1` is a defense-in-depth security hardening release closing all audit and red-team findings across ZIP/Office container inspection, file-level metadata scanning, binary/text secret detection, worktree/symlink safety, `rclone` filter validation, and modularized guardrails.

**Frozen Runtime Commit:** `3bc31af44de3767bfee290715044b6cdfffa6ade` (`action.yml` and `src/` are byte-for-byte identical to `v1.2.1`).

### Security Hardening
- **Strict ZIP/Office/ZIP64 preflight & full file-level metadata scanning** (`src/guardrails_lib/archives.py`):
  - Strictly validates EOCD uniqueness (`eocd_abs + 22 + comment_len == size`), rejects embedded `PK\x05\x06` signatures in comments, multi-volume archives, missing/inconsistent ZIP64 records, and trailing garbage.
  - Enforces zero prepended bytes (`allow_sfx=False`) on read-only Office/nested containers, blocks hidden `PK\x03\x04`/`PK\x01\x02`/`PK\x05\x06` headers before `base_offset` on SFX ZIPs, verifies LFH↔CD `flags`/`method`/`filename`/size/CRC parity plus 12/16/20/24-byte Data Descriptors (when flag `0x08` is set, all four formats covered by regression tests including 20B unsigned ZIP64 Data Descriptors), and enforces tight gap-free/overlap-free span coverage (`base_offset` → `actual_cd_start`) to close unregistered orphan Local File Header bypasses.
  - Strictly parses all CD and LFH Extra Field TLV records per PKWARE APPNOTE 4.5 (`_parse_extra_tlv()`, failing closed with `CORRUPT_ZIP` on truncated headers or overflowing payloads) and scans all ZIP metadata zones under the shared `ScanBudget` (`_scan_metadata_bytes()`): archive EOCD comment, ZIP64 EOCD extensible data sector (`rec_size > 44`), member filenames, member comments (`ZipInfo.comment`), CD/LFH Extra Field TLV payloads, and raw wrappers — covering `UNSUPPORTED_ARCHIVE` magics, binary/wide/zero-width runs, full UTF-8/normalized/JWT/high-entropy text rules, and bounded recursive embedded ZIP/gzip payloads (with wrapper-aware de-duplication so valid embedded ZIP secrets report `SECRET_DETECTED`).
  - Upgrades `is_zip_like_fileobj()` to full-file streaming (1 MiB chunks + 64B overlap, catching SFX ZIPs with >64 KiB trailing padding) unconditionally across **all** extensions (`DISGUISED_ARCHIVE` on non-archive extensions), scans Office/tar/gzip containers recursively up to `MAX_CONTAINER_DEPTH=3`, and searches entire files for `7z`/`RAR` magics (`UNSUPPORTED_ARCHIVE`).
  - Preserves pre-flight `ZIP_FILE_COUNT_EXCEEDED` checks before `zipfile.ZipFile()` and asserts `len(zf.infolist()) == expected_entries`.
- **Deep binary, wide-encoding & credential scanning**: streams binary/NUL-padded files instead of skipping them; strips UTF-32/UTF-16/UTF-8 zero-width byte sequences; adds UTF-32LE/BE printable-run scans, glued-prefix text rules, quoted/hyphenated high-entropy assignments, `ey`/`ew` JWT validation, literal-anchor prefiltering, and a 120s `SCAN_TIMEOUT` guard; adds `.aws/config`, `.gnupg/`, `secring.gpg`, `private-keys-v1.d/`, `.azure/`, `.composer/auth.json`, and `.m2/settings.xml`.
- **Delivery, symlink & path isolation**: blocks symlink ancestors in `target_subdir` via segment-by-segment `os.lstat` (`PROTECTED_PATH_BLOCKED`); rejects collisions with untracked `.gitignore` files (`DIRTY_WORKTREE`); enforces two-layer permanent-path protection on `mirror_delete`; adds `rsync --checksum` and root-anchored `/.git` / `/.github` excludes; binds `HEAD`, `base_branch`, `push_mode`, `pr_branch`, and POSIX file modes into the 64-hex snapshot token; independently verifies `STAGED_COUNT` and rejects non-regular entries in `STAGE_DIR`; adds `.gitea`/`.forgejo`/`.buildkite` (permanent) and `justfile`/`Taskfile.yml`/`Taskfile.yaml` (`allow_build_config_files`).
- **Pull, validation, workflow & CI hardening**: exclusive `0700` temp directories (`O_EXCL | O_NOFOLLOW`, `0600` files); JSON-escaped `private_key` masking; strict `rclone` filter validation; error redaction & `rclone` retry/rate limits; exact lowercase `push_mode` guards and `pr_branch`/`target_subdir` concurrency isolation in `sync-reusable.yml`; idempotent PR title/label sync; `persist-credentials: false` and expanded `secret_re` in CI.

### Added & Changed
- **Modular architecture**: split `src/guardrails.py` into pure-stdlib `src/guardrails_lib/` (`constants.py`, `encoding.py`, `secrets.py`, `archives.py`, `paths.py`, `scanner.py`) with a backwards-compatible 44-line facade.
- **Verification matrix**: added real SHA-256-verified `rclone v1.76.1` `:local:` filter integration tests on Linux `amd64` and `arm64`, 43 Python unit/regression tests (incl. ZIP metadata TLV/comment/LFH-extra/ZIP64-extensible/filename/embedded-compressed & 20B Data Descriptor suites), and 320 deterministic fuzz cases (`tests/test_fuzz_guardrails.py`).
- **Docs & governance**: added `docs/ERROR_CODES.md`, `CONTRIBUTING.md`, `.github/CODEOWNERS`, `.github/ISSUE_TEMPLATE/bug_report.yml`, and `.github/pull_request_template.md`; pinned `sync-reusable.yml`, `README.md` Quick Start, and inline caller examples to `3bc31af44de3767bfee290715044b6cdfffa6ade`.

### Verification Boundaries & Disclosure
- Real `rclone v1.76.1` `:local:` filter integration and deterministic fuzzing run on Linux `amd64`/`arm64` CI.
- **Live online E2E against real GCP Workload Identity Federation (WIF / OIDC) and Google Shared Drive remains pending manual maintainer execution in `e2e-sandbox`** via `.github/workflows/live-e2e.yml`.
- `examples/caller-reusable.yml` cannot self-pin its own release commit SHA before publication — pin it to the published release commit SHA after release.
