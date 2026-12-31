---
title: CSP Headers Check
date: 2026-12-31 17:30:05 +00:00
tags:
  - put2-hash
  - GitHub Actions
draft: false
repo: https://github.com/put2-hash/csp-headers-check
marketplace: https://github.com/marketplace/actions/csp-headers-check
version: v1.1.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks and optionally fixes Content Security Policy (CSP) hashes declared in `_headers` files against inline script and style elements in an HTML page. It detects stale hashes, validates them against the current content, and can update the hashes as needed, suitable for CI/CD integration. The tool supports various hash types and handles different CSP directive combinations, ensuring secure inline content deployment without breaking the site.
---


Version updated for **https://github.com/put2-hash/csp-headers-check** to version **v1.1.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/csp-headers-check) to find the latest changes.

## Action Summary

This GitHub Action checks and optionally fixes Content Security Policy (CSP) hashes declared in `_headers` files against inline script and style elements in an HTML page. It detects stale hashes, validates them against the current content, and can update the hashes as needed, suitable for CI/CD integration. The tool supports various hash types and handles different CSP directive combinations, ensuring secure inline content deployment without breaking the site.

## What's Changed

## v1.1.3

- Security fix: --fix --prune no longer removes the last hash when doing so would re-enable 'unsafe-inline'. Earlier versions with --prune were affected.
- Non-UTF-8 HTML is now rejected (exit 2); malformed nonce/hash sources no longer count.
- Breaking: with several CSP rules, --pattern now exits 2 unless --allow-overlap is given.
- CI: pinned build, added Dependabot and CodeQL.
