---
title: turncoat dependency diff
date: 2027-01-01 03:24:19 +00:00
tags:
  - abdulwaarith0
  - GitHub Actions
draft: false
repo: https://github.com/abdulwaarith0/turncoat
marketplace: https://github.com/marketplace/actions/turncoat-dependency-diff
version: v0.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The turncoat GitHub Action is designed to help identify and document changes in dependencies, including new features, security updates, and code execution behavior. It compares two versions of a package or library, highlighting potential risks such as network calls, process executions, and import times. The action provides insights into how the updated version behaves during installation and runtime, helping developers detect unexpected changes that could pose security threats or performance issues.
---


Version updated for **https://github.com/abdulwaarith0/turncoat** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/turncoat-dependency-diff) to find the latest changes.

## Action Summary

The turncoat GitHub Action is designed to help identify and document changes in dependencies, including new features, security updates, and code execution behavior. It compares two versions of a package or library, highlighting potential risks such as network calls, process executions, and import times. The action provides insights into how the updated version behaves during installation and runtime, helping developers detect unexpected changes that could pose security threats or performance issues.

## What's Changed

Same analysis as 0.2.0. This release renames the Action to "turncoat dependency diff" for the GitHub Marketplace (workflows still use `abdulwaarith0/turncoat@v0.2.1`) and is the first on crates.io built from its tag: `cargo install turncoat --locked`.

Prebuilt turncoat binaries for Linux (x86_64, arm64; static), macOS (arm64, x86_64) and Windows (x86_64). Verify downloads against SHA256SUMS. The GitHub Action uses these when pinned to this tag (`uses: abdulwaarith0/turncoat@v0.2.1`).

