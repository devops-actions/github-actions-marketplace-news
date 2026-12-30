---
title: LeakGuard Credential Leakage Guard
date: 2026-12-30 10:59:27 +00:00
tags:
  - KageRyo
  - GitHub Actions
draft: false
repo: https://github.com/KageRyo/LeakGuard
marketplace: https://github.com/marketplace/actions/leakguard-credential-leakage-guard
version: v0.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  LeakGuard is a lightweight secret & credential leakage guard for CI pipelines that scans source code, configs, logs, fixtures, snapshots, notebooks, and artifacts for accidentally exposed credentials. It operates offline, running without servers or APIs, and provides an explainable confidence score based on context clues. Use it in conjunction with other security tools like Gitleaks or GitHub Secret Scanning to detect credentials before they are leaked.
---


Version updated for **https://github.com/KageRyo/LeakGuard** to version **v0.3.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/leakguard-credential-leakage-guard) to find the latest changes.

## Action Summary

LeakGuard is a lightweight secret & credential leakage guard for CI pipelines that scans source code, configs, logs, fixtures, snapshots, notebooks, and artifacts for accidentally exposed credentials. It operates offline, running without servers or APIs, and provides an explainable confidence score based on context clues. Use it in conjunction with other security tools like Gitleaks or GitHub Secret Scanning to detect credentials before they are leaked.

## What's Changed

LeakGuard v0.3.0 scans UTF-16 text files, such as a `.env` written by PowerShell on Windows. Before, they were skipped as binary, so a credential in such a file was not reported.

## Before you update

A repository that passed with v0.2.0 can fail with v0.3.0 when a UTF-16 file contains a credential. Remove and replace the credential, or suppress a deliberate fixture with [an inline marker or `.leakguard.toml`](https://github.com/KageRyo/LeakGuard/blob/v0.3.0/README.md#suppress-intentional-findings).

Options, report formats and exit codes are unchanged. The [README](https://github.com/KageRyo/LeakGuard/blob/v0.3.0/README.md) lists which files are scanned. (#9)

## Upgrade

```yaml
      - uses: KageRyo/LeakGuard@v0.3.0
        with:
          mode: diff
          base: ${{ github.event.pull_request.base.sha }}
```

## Validation

Release source: `2dd07a12eff5125842ec3ea99305cf96001d9ca6`.

- 62 Rust tests and 9 Action integration cases; formatting, strict Clippy, Rust 1.85 MSRV and Linux/Windows/macOS CI.
- [Main CI](https://github.com/KageRyo/LeakGuard/actions/runs/52708908601), [version tag CI](https://github.com/KageRyo/LeakGuard/actions/runs/52709312056) and [three-platform release build with extracted-binary smoke](https://github.com/KageRyo/LeakGuard/actions/runs/52709312016) passed.
- The draft assets matched all three checksums and each contained one executable. The Linux draft reported a UTF-16 `.env` with exit 1 and did not print the credential; a clean file exited 0 and a missing file 2.

## SHA-256

| Archive | SHA-256 |
| --- | --- |
| `leakguard-v0.3.0-aarch64-apple-darwin.tar.gz` | `36719595a43919072496b39b587ab9ec978597a323700786ff8d431f343ebd13` |
| `leakguard-v0.3.0-x86_64-pc-windows-msvc.zip` | `9deef020f749d5da246514b054db60f510921f80338cf47a5c727696c155077d` |
| `leakguard-v0.3.0-x86_64-unknown-linux-gnu.tar.gz` | `54abef34636a582510c90af11f91c91b9f73a7f73bb9eb47ba1ec88b3fb42738` |

## Published Action verification

The [`KageRyo/LeakGuard@v0.3.0` consumer smoke](https://github.com/KageRyo/LeakGuard/actions/runs/52709825929) passed after publication, and the public downloads match the draft checksums. The `v1` alias points to the same commit as `v0.3.0`. Pin `@v0.2.0` or a commit SHA to stay on the previous version.

