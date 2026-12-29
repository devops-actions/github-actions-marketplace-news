---
title: GDrive to GitHub Sync
date: 2026-12-29 12:01:13 +00:00
tags:
  - r3v01nter
  - GitHub Actions
draft: false
repo: https://github.com/r3v01nter/gdrive-to-github-action
marketplace: https://github.com/marketplace/actions/gdrive-to-github-sync
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the synchronization of files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a chosen GitHub repository. It uses pinned rclone with SHA256 verification to ensure data integrity and security during file transfers. The action also includes features like AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to enhance reliability and security.
---


Version updated for **https://github.com/r3v01nter/gdrive-to-github-action** to version **v1.1.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdrive-to-github-sync) to find the latest changes.

## Action Summary

This GitHub Action automates the synchronization of files, `.zip` bundles, and native Google Docs from a specified Google Drive folder into a chosen GitHub repository. It uses pinned rclone with SHA256 verification to ensure data integrity and security during file transfers. The action also includes features like AI rules-file backdoor protection, secret scanning, two-phase snapshot deletion, and idempotent Pull Request delivery to enhance reliability and security.

## What's Changed

## What's New in v1.1.0

`v1.1.0` tightens worktree isolation, upgrades two-phase mirror-delete snapshots to bind full target file state, enforces least-privilege runtime permissions in the reusable workflow, clarifies security boundaries, and adds a manual sandbox E2E workflow.

### Security & Data Integrity
- **Worktree isolation & precise staging (`DIRTY_WORKTREE`)**: Pre-write checks require an empty Git index, a clean full worktree when targeting repository root (`.` / `ROOT`), and a clean target directory for subdir syncs. Non-mirror runs filter untracked `.gitignore` matches with `git check-ignore -z --stdin` and stage only synced paths via literal NUL-separated pathspecs (`git --literal-pathspecs add --pathspec-from-file=... --pathspec-file-nul`), preserving updates to already-tracked ignored files while leaving unrelated artifacts outside `target_subdir` untouched.
- **Full 64-hex full-state mirror delete snapshot**: Upgraded two-phase confirmation tokens from `DELETE:<count>:<sha256_16>` to `DELETE:<count>:<sha256_64>`, binding:
  - `target_subdir`
  - Every staged file's path and streaming SHA-256 content hash
  - Every planned deletion entry's path, on-disk type or symlink target (via `os.lstat` / `os.readlink` without following symlinks), and streaming content SHA-256
  - Recomputed immediately before `rsync --delete`; any content, type, symlink-target, or concurrent path change aborts with zero deletions (`SNAPSHOT_MISMATCH`). Unresolvable paths (e.g., filenames with newlines/control characters) fail closed with `INVALID_INPUT` (redacted on public repos unless `debug_listing=true`). Legacy 16-hex preview tokens are rejected.
- **Allowlist warning visibility**: Exact `exempt_github_token_sha256` matches now emit `::warning::Allowlist exemption applied` instead of `[INFO]`.

### Least Privilege & Immutable Supply Chain
- **Split reusable workflow permissions**: `.github/workflows/sync-reusable.yml` removes top-level `permissions:` and splits execution into `sync_direct` (`contents: write` only) and `sync_pr` (`contents: write` + `pull-requests: write`), enforced by a new CI gate alongside 4-way outputs parity (`action.yml`, `workflow_call`, `sync_direct`, `sync_pr`). Direct Composite Action callers using `push_mode: direct` need only `contents: write`; callers invoking `sync-reusable.yml` must still satisfy GitHub Actions' static `workflow_call` permission union.
- **Immutable runtime pinning**: Both `sync_direct` and `sync_pr` in `sync-reusable.yml` are pinned to the frozen `v1.1.0` runtime commit `af2f040e83999c553b697e5409d6c545e682be10` (`action.yml` and `src/` are byte-for-byte identical to this release).

### Transparency & Testing
- **Honest security boundaries**: `README.md` prominently states that passing regex scans do not guarantee files are secret- or PII-free, binary office/media files and unextracted `.zip` archives (`unzip_archives: false`) are not inspected internally, encrypted archives fail closed without cracking, and `push_mode: pr` is recommended for critical repositories or untrusted upstream sources.
- **Manual sandbox E2E workflow**: Added `.github/workflows/live-e2e.yml` (`workflow_dispatch`, isolated branch, strict 5-point PR idempotency assertions, explicit cleanup status reporting in Step Summary, graceful skip when sandbox secrets are absent). Validated with `actionlint` and CI; live public-repo sandbox execution is pending dedicated sandbox secrets configuration.
- **Dual-architecture CI**: Passed `ubuntu-latest` (AMD64) and `ubuntu-24.04-arm` (ARM64) CI including `actionlint v1.7.12`, ShellCheck, 30 guardrail tests, `validate`/`pull`/`deliver` regression suites (including deletion content/symlink/newline mutation tests), and live `rclone v1.76.1` SHA-256 verification.

### Usage
```yaml
- uses: r3v01nter/gdrive-to-github-action@v1.1.0 # or pin af2f040e83999c553b697e5409d6c545e682be10
```

