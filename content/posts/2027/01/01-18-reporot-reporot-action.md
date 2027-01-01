---
title: RepoRot Contract & Harness Gate
date: 2027-01-01 18:42:39 +00:00
tags:
  - reporot
  - GitHub Actions
draft: false
repo: https://github.com/reporot/reporot-action
marketplace: https://github.com/marketplace/actions/reporot-contract-harness-gate
version: v1.3.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action, `reporot/reporot-action@v1`, automates the process of detecting and blocking Pull Requests that introduce contract-breaking changes to code or schema while leaving AI instructions in sync. It provides a zero-token, 80ms deterministic method for verifying contracts across TypeScript/JS, Python, Go, and Rust, ensuring that PRs adhere to documented requirements without unnecessary comments or noise. The action is designed to help teams maintain clean documentation and code bases by enforcing contract consistency.
---


Version updated for **https://github.com/reporot/reporot-action** to version **v1.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/reporot-contract-harness-gate) to find the latest changes.

## Action Summary

This GitHub Action, `reporot/reporot-action@v1`, automates the process of detecting and blocking Pull Requests that introduce contract-breaking changes to code or schema while leaving AI instructions in sync. It provides a zero-token, 80ms deterministic method for verifying contracts across TypeScript/JS, Python, Go, and Rust, ensuring that PRs adhere to documented requirements without unnecessary comments or noise. The action is designed to help teams maintain clean documentation and code bases by enforcing contract consistency.

## What's Changed

Zero-token AI Harness & 4-Language Incremental Contract Ratchet PR Gate (`C-01..C-04`) for GitHub Actions — zero LLM calls, zero source-code egress, and `step-security/harden-runner@v2` (`egress-policy: block`) ready.

### What's included in `v1.3.1`
- **Pinned SHA-256 integrity verification**: Downloads and verifies the unminified Source-Available Pro engine (internal package `1.0.2`, `<120KB`, zero `eval`) in memory before extraction.
- **Hardened PR annotations**: Sticky PR comments and inline `::error` annotations with prompt/command-injection sanitization.
- **Graceful read-only & air-gapped fallback**: Degrades cleanly to `$GITHUB_STEP_SUMMARY` on read-only `GITHUB_TOKEN` (`403`) or egress-blocked runners, and supports `./vendor` offline tarballs for private repos.
- **CLI & Docs**: https://github.com/reporot/reporot · https://reporot.com/
