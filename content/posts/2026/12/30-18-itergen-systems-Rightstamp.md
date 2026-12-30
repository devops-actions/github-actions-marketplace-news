---
title: Rightstamp
date: 2026-12-30 18:04:30 +00:00
tags:
  - itergen-systems
  - GitHub Actions
draft: false
repo: https://github.com/itergen-systems/Rightstamp
marketplace: https://github.com/marketplace/actions/rightstamp
version: v0.2.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Rightstamp is a lightweight, IDE-agnostic CLI tool for managing copyright headers in git repositories. It provides a single self-contained binary with one config per repository, Git-backed years, rich templating, smart header detection, plain git hooks and CI verification, and supports multiple platforms including macOS, Linux, Windows (including Git for Windows `sh`).**
---


Version updated for **https://github.com/itergen-systems/Rightstamp** to version **v0.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rightstamp) to find the latest changes.

## Action Summary

**Rightstamp is a lightweight, IDE-agnostic CLI tool for managing copyright headers in git repositories. It provides a single self-contained binary with one config per repository, Git-backed years, rich templating, smart header detection, plain git hooks and CI verification, and supports multiple platforms including macOS, Linux, Windows (including Git for Windows `sh`).**

## What's Changed

### Bug Fixes

- harden atomic file writer temp file handling (#12) (c050381ccd)

### Verification

Verify downloaded archives against `SHA256SUMS`:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

**Full Changelog**: https://github.com/itergen-systems/Rightstamp/compare/v0.2.1...v0.2.2

