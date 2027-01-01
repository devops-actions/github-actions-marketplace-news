---
title: Rightstamp
date: 2027-01-01 09:51:59 +00:00
tags:
  - itergen-systems
  - GitHub Actions
draft: false
repo: https://github.com/itergen-systems/Rightstamp
marketplace: https://github.com/marketplace/actions/rightstamp
version: v0.2.10
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Rightstamp is a lightweight CLI tool that automates the management of copyright headers in Git repositories. It replaces outdated headers and JetBrains legacy notices, handles multiple licence scopes, provides rich templating capabilities, and works directly from `.githooks/pre-commit` hooks or CI verification. The tool is self-contained with no runtime dependencies, making it IDE-agnostic and works across different operating systems and languages.
---


Version updated for **https://github.com/itergen-systems/Rightstamp** to version **v0.2.10**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rightstamp) to find the latest changes.

## Action Summary

Rightstamp is a lightweight CLI tool that automates the management of copyright headers in Git repositories. It replaces outdated headers and JetBrains legacy notices, handles multiple licence scopes, provides rich templating capabilities, and works directly from `.githooks/pre-commit` hooks or CI verification. The tool is self-contained with no runtime dependencies, making it IDE-agnostic and works across different operating systems and languages.

## What's Changed

### Bug Fixes

- sanitize terminal output, reject FIFOs, canonicalize Windows pat… (#22) (a2fefa9766)

### Verification

Verify downloaded archives against `SHA256SUMS`:

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

**Full Changelog**: https://github.com/itergen-systems/Rightstamp/compare/v0.2.9...v0.2.10

