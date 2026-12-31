---
title: Rightstamp
date: 2026-12-31 02:57:43 +00:00
tags:
  - itergen-systems
  - GitHub Actions
draft: false
repo: https://github.com/itergen-systems/Rightstamp
marketplace: https://github.com/marketplace/actions/rightstamp
version: v0.2.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Rightstamp is a lightweight, IDE-agnostic CLI tool designed to manage copyright headers in git repositories. It replaces outdated headers and JetBrains legacy notices across various comment styles without duplicating information, while preserving third-party licences and ordinary docblocks. The tool provides features such as single self-contained binary distribution, repository-level configuration management, dynamic templating, and smart header detection, ensuring consistent usage across different editors and systems.
---


Version updated for **https://github.com/itergen-systems/Rightstamp** to version **v0.2.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rightstamp) to find the latest changes.

## Action Summary

Rightstamp is a lightweight, IDE-agnostic CLI tool designed to manage copyright headers in git repositories. It replaces outdated headers and JetBrains legacy notices across various comment styles without duplicating information, while preserving third-party licences and ordinary docblocks. The tool provides features such as single self-contained binary distribution, repository-level configuration management, dynamic templating, and smart header detection, ensuring consistent usage across different editors and systems.

## What's Changed

### Bug Fixes

- confine licence template file paths to the config directory (#16) (ea600b9046)

### Verification

Verify downloaded archives against `SHA256SUMS`:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

**Full Changelog**: https://github.com/itergen-systems/Rightstamp/compare/v0.2.3...v0.2.4

