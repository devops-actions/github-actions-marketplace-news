---
title: Vigilance Supply-Chain Action
date: 2026-12-31 09:12:36 +00:00
tags:
  - vigihq
  - GitHub Actions
draft: false
repo: https://github.com/vigihq/vigi-action
marketplace: https://github.com/marketplace/actions/vigilance-supply-chain-action
version: v2.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Vigilance Supply-Chain Action is designed to scan pull requests, GitHub workflows, and repository autorun files for malicious releases before they merge. It checks package coordinates and other potential security vulnerabilities in public repositories without uploading any source code or private repository files. The action uses a verified Vigilance scanner binary and outputs SARIF reports for Code Scanning integration. It can be used to detect and notify of errors on pull requests, both in public and private repositories.
---


Version updated for **https://github.com/vigihq/vigi-action** to version **v2.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vigilance-supply-chain-action) to find the latest changes.

## Action Summary

The Vigilance Supply-Chain Action is designed to scan pull requests, GitHub workflows, and repository autorun files for malicious releases before they merge. It checks package coordinates and other potential security vulnerabilities in public repositories without uploading any source code or private repository files. The action uses a verified Vigilance scanner binary and outputs SARIF reports for Code Scanning integration. It can be used to detect and notify of errors on pull requests, both in public and private repositories.

## What's Changed

Vigilance Supply-Chain Action v2.2.0 (verified for `Vigilance 2.7.0`):

- Set `continue-on-error: true` on `upload-sarif` so repositories without Code Scanning or `security-events: write` still complete cleanly.
- Added `fetch-depth: 0` to the repository workflow checkout step for diff scoping.
- Rewrote `README.md` with a 6-line quick start, scan output previews, and clear lockfile lookup coverage (`npm`, `PyPI`, and `Go` cloud verdicts plus non-registry URL checks across all 11 lockfile formats).
- Updated `action.yml`, SARIF metadata, PR comments, and Retina previews to canonical `vigihq.com/github-action` URLs and `Vigilance` naming.

