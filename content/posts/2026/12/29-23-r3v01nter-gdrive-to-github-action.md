---
title: GDrive to GitHub Sync
date: 2026-12-29 23:21:05 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.2.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action syncs files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a GitHub repository using SHA256-pinned `rclone`. It automates tasks such as secure file extraction, AI rules-based protection, secret scanning, and ensures idempotent pull requests. The action supports both keyless authentication with Workload Identity Federation (WIF) and requires the JSON key of a Google Cloud Service Account with read-only permissions on the specified folder.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.2.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

This GitHub Action syncs files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a GitHub repository using SHA256-pinned `rclone`. It automates tasks such as secure file extraction, AI rules-based protection, secret scanning, and ensures idempotent pull requests. The action supports both keyless authentication with Workload Identity Federation (WIF) and requires the JSON key of a Google Cloud Service Account with read-only permissions on the specified folder.

## What's Changed

## What's New in v1.2.0

`v1.2.0` is a 100% backwards-compatible release adding keyless GCP Workload Identity Federation (WIF) authentication, Google Shared Drive support, fine-grained path filters, zero-write dry-run previews, and PR title/label customization.

### Key Additions
- **Keyless GCP WIF / OIDC auth (`gdrive_access_token`)**: Pass short-lived OAuth2 access tokens (e.g. `google-github-actions/auth@9f7340860df7cdfaba9f643d21e26ff0024a5e77 # v3.1.0` with `token_format: access_token` and `create_credentials_file: false`) instead of long-lived Service Account JSON keys. `gdrive_sa_json` is now optional and strictly mutually exclusive with `gdrive_access_token`. Tokens are masked with `::add-mask::`, scoped solely to `validate`/`pull`, stored only in an ephemeral `0600` `rclone.conf` (55-min UTC expiry), and deleted on exit with zero workspace residue. `sync-reusable.yml` exposes optional `secrets.GDRIVE_ACCESS_TOKEN` without adding `id-token` permissions.
- **Google Shared Drive support (`gdrive_team_drive_id`)**: Validate optional Shared Drive IDs (`^[A-Za-z0-9_-]{8,128}$`) and emit `team_drive = ...` in the ephemeral `0600` `rclone.conf` for both auth modes.
- **Fine-grained path filters (`include_patterns` & `exclude_patterns`)**: Brace-aware comma/newline-separated `rclone` glob rules (max 100 rules, 256 chars each) compiled into a `0600` temporary `--filter-from` file (excludes first, then includes, trailing `- **`) applied uniformly to `rclone size`, `lsf`, and `copy`. Mutually exclusive with `mirror_delete=true` to prevent wiping excluded files.
- **Zero-write dry-run mode (`dry_run`)**: Runs `validate` → `pull` → `guardrails`, `DIRTY_WORKTREE` checks, and read-only `rsync -an` preview without modifying the repository workspace, creating target directories (`mkdir -p`), editing `.git/config`, committing, pushing, or opening PRs. Writes a privacy-respecting `Dry-Run Preview` Step Summary and computes the full 64-hex `delete_snapshot_token` when paired with `mirror_delete=true`.
- **PR title & label customization (`pr_title` & `pr_labels`)**: Optional single-line PR title (max 200 chars) and up to 10 comma-separated labels (max 50 chars each). Missing target-repo labels emit `::warning::` without failing PR delivery.
- **New examples & CI gates**: Added `examples/caller-action-wif.yml` and `examples/caller-multi-folder.yml`. CI now verifies `GDRIVE_ACCESS_TOKEN` scoping, non-secret `inputs` parity between `action.yml` and `sync-reusable.yml`, and forbids `id-token` permissions on `sync-reusable.yml`.

### Verification & Scope Notes
- **Immutable runtime pinning**: Both `sync_direct` and `sync_pr` in `.github/workflows/sync-reusable.yml` are pinned to the frozen `v1.2.0` runtime commit `45fd153d4a79af8ec016dbb78268ba3533d15a03` (`action.yml` and `src/` are byte-for-byte identical to this release).
- **Dual-architecture CI**: Passed `ubuntu-latest` (AMD64) and `ubuntu-24.04-arm` (ARM64) CI including `actionlint v1.7.12`, ShellCheck, 30 guardrail tests, expanded `validate`/`pull`/`deliver` offline/integration regression suites, and live `rclone v1.76.1` SHA-256 verification.
- **Testing boundaries**:
  - Live online E2E against real GCP WIF/OIDC and Google Shared Drive has not yet been executed in this public repository; current verification relies on dual-arch offline/mock tests.
  - `include_patterns`/`exclude_patterns` passed dual-arch offline regression tests, which do not exhaustively validate every live `rclone` glob edge case.
  - `dry_run=true` guarantees zero writes to the repository working tree, Git index, `.git/config`, and remote branches; ephemeral config, downloaded files, and preview artifacts are still created under `RUNNER_TEMP` and cleaned up on exit.

### Usage
```yaml
- uses: r3v01nter/gdrive-to-github-action@v1.2.0 # or pin 45fd153d4a79af8ec016dbb78268ba3533d15a03
```

