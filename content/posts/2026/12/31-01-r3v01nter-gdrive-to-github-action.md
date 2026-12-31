---
title: GDrive to GitHub Sync
date: 2026-12-31 01:45:52 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action synchronizes files from a Google Drive folder into a GitHub repository using SHA-256-pinned rclone, ensuring secure file extraction and protection against secrets and AI-driven backdoors. It supports exporting Google Docs and allows for two-phase snapshot deletion to prevent accidental deletions and ensures idempotent PR delivery with retries. The action is designed to be used in workflows on Linux and can handle GCP Workload Identity Federation without JSON keys, providing fine-grained control over permissions and authentication methods.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.4.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

This GitHub Action synchronizes files from a Google Drive folder into a GitHub repository using SHA-256-pinned rclone, ensuring secure file extraction and protection against secrets and AI-driven backdoors. It supports exporting Google Docs and allows for two-phase snapshot deletion to prevent accidental deletions and ensures idempotent PR delivery with retries. The action is designed to be used in workflows on Linux and can handle GCP Workload Identity Federation without JSON keys, providing fine-grained control over permissions and authentication methods.

## What's Changed

## What's New in v1.4.0

`v1.4.0` delivers a major performance, detection, isolation, and engineering-tooling upgrade across two merged milestones (PR #1 and PR #2). Runtime code (`action.yml` and `src/`) is byte-for-byte frozen at commit **`f19fc9998f8ab647abe2d7aa9ea51a8faeb37437`** (verified by `main` dual-arch CI Run #52787963787 and OpenSSF Scorecard Run #52787963847).

### Performance & Architecture
- **Single-pass fused streaming scanner (40+ MB/s)**: Each ordinary staged file is now read once in 1 MiB windows — capturing `magic_head`, scanning `7z`/`RAR` signatures, sniffing ZIP structure signals, and performing inline secret scanning — while preserving exact error priority (`UNSUPPORTED_ARCHIVE` > `DISGUISED_ARCHIVE` > `SECRET_DETECTED` > `CORRUPT_ZIP` for fake-magic plaintext, and exact `exempt_github_token_sha256` exemptions). Byte prefilters (lead-byte-gated `ZERO_WIDTH_BYTES_RE`, stride-2 `8xNUL` UTF-16/UTF-32 guards, exact per-rule lowercase literal anchors `RULE_ANCHORS_LOW`, case-sensitive `:AA`/`ey`/`ew` gates, `GENERIC_KEY_SEP_RE`, and `>10%` undecodable UTF-8 binary fast-path) accelerate 16 MiB benign binary scans past 40 MB/s on both `amd64` and `arm64` (measured at 44.3 MB/s on `ubuntu-latest` and 40.7 MB/s on `ubuntu-24.04-arm` in CI Run #52757850130).
- **Modular split of `archives.py` and `tests/test_guardrails.py`**: Split `archives.py` into `src/guardrails_lib/zip_preflight.py`, `src/guardrails_lib/container_scan.py`, and a slim backwards-compatible `src/guardrails_lib/archives.py`. Split `tests/test_guardrails.py` into `tests/_guardrails_test_base.py` plus five domain suites (`test_guardrails_core.py`, `test_secrets.py`, `test_paths.py`, `test_archives_zip.py`, `test_archives_containers.py`) with explicit imports (zero star imports). Modernized `src/` type annotations to Python 3.10 syntax.
- **`RUNNER_TOOL_CACHE` reuse for `rclone v1.76.1`**: Checks `${RUNNER_TOOL_CACHE}/rclone/${RCLONE_VERSION}/${RCLONE_ARCH}/rclone` (non-symlink, executable, version-verified) before downloading from GitHub; populates the cache best-effort atomically after SHA-256 verification and hardens cleanup variable guards under `set -u`.

### Security & False-Positive Controls
- **Global shared `ScanBudget`**: Shares a single `ScanBudget` across `.zip` extraction and all Office ZIP, `tar`, and `gzip` container scans so multiple containers cannot combine past `max_unzip_total`.
- **10 new high-signal gitleaks-aligned secret rules**: Adds `AGE_SECRET_KEY`, `HASHICORP_VAULT_TOKEN`, `SHOPIFY_TOKEN`, `DIGITALOCEAN_TOKEN`, `LINEAR_API_KEY`, `SUPABASE_TOKEN`, `CLOUDFLARE_ORIGIN_CA`, `TWILIO_API_KEY`, `AZURE_STORAGE_KEY`, and placeholder-filtered `URL_BASIC_AUTH`. Expands generic assignment keywords (`pwd`, `passwd`, `credential`, `secret_key`, `access_token`, `auth_token`) and tightens placeholder exemption to strict whole-value matching (`is_placeholder_value()`).
- **Repository-side `.gdrive-sync-ignore` allowlist**: Optional file read **strictly** from a regular non-symlink `.gdrive-sync-ignore` at repository root (max 200 rules, 256 KiB, `secret:<RULE_NAME>:<rel_posix_glob>`, segment-safe POSIX glob where `*` does not cross `/`, matching both `target_subdir`-relative and repo-root-relative paths). Permanently blocked from upstream Google Drive (`PERMANENT_PROTECTED_NAMES`, `PERMANENT_PROTECTED`, `count_stage()`, `validate.sh`, `common.sh`, and `rsync` exclude/protect args). Emits redacted `::warning::Ignore rule applied (.gdrive-sync-ignore): ...` annotations on hit and **never** exempts `SENSITIVE_EMBEDDED_NAME`, sensitive credential filenames (`.env`, `id_ed25519`), protected paths, agent/build configs, archives, or size limits.
- **Delivery isolation & host prerequisite checks**: `src/validate.sh` checks `python3`, `curl`, `unzip` (plus `git`/`rsync` when `dry_run != true`, and `gh` for non-dry-run `pr` mode) up front (`INVALID_INPUT`). `src/deliver.sh` defensively runs `unset GDRIVE_SA_JSON GDRIVE_ACCESS_TOKEN` at entry, executes all delivery `git` calls with `-c core.hooksPath=/dev/null` (`git_safe` / `helpers.py`) so local repository hooks cannot execute during sync, and enforces root-anchored `--exclude='/.git' --exclude='/.github' --exclude='/.gdrive-sync-ignore'` in both mirror and non-mirror `rsync` modes.

### Tooling, Governance & Supply Chain
- **Dev-only Python tooling (`pyproject.toml`)**: Zero third-party runtime dependencies retained. Dual-arch CI runs pinned `ruff==0.17.8` (0 errors), `mypy==2.5.0` (0 issues across 12 source files), and `coverage==7.18.1` (70 Python tests, 76% line coverage under `unittest`; `src/deliver_lib/helpers.py` CLI paths are exercised end-to-end by `tests/test_deliver.sh`), alongside `actionlint v1.7.12`, SHA-256-verified `zizmor v1.34.0` (0 findings; 6 ignored, 20 suppressed), `ShellCheck` (9 scripts), and real `rclone v1.76.1` SHA-256 + `:local:` filter integration tests on both `ubuntu-latest` and `ubuntu-24.04-arm`.
- **Governance updates**: Added `SUPPORT.md` (help channels & solo-maintainer best-effort boundary) and upgraded `.github/dependabot.yml` with a 7-day `cooldown` and `github-actions-minor-patch` update grouping.
- **Immutable SHA pins**: `.github/workflows/sync-reusable.yml` (all 3 jobs), `README.md` Quick Start, `examples/caller-action.yml`, `examples/caller-action-wif.yml`, `examples/caller-multi-folder.yml`, and `.github/ISSUE_TEMPLATE/bug_report.yml` are pinned to `f19fc9998f8ab647abe2d7aa9ea51a8faeb37437 # v1.4.0`. `examples/caller-reusable.yml` remains a pre-release `@v1.4.0` placeholder until pinned to the published release commit SHA after release.

### Explicit Verification Boundaries
- Repository Tag Protection rulesets (`Protect release tags`) are **not** equivalent to GitHub Immutable Releases.
- Live online end-to-end verification against GCP Workload Identity Federation (`gdrive_access_token`) and Google Shared Drives (`gdrive_team_drive_id`) remains pending manual maintainer execution in the isolated `e2e-sandbox` environment via `.github/workflows/live-e2e.yml`.
- Pattern and entropy scanning cannot catch arbitrary custom credential formats or personal data (IDs, invoices, private photos), and unextracted `.zip` archives (`unzip_archives: false`) are not inspected internally.
