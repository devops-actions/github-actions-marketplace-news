---
title: Setup Runx
date: 2027-01-01 17:47:24 +00:00
tags:
  - aryankahar31
  - GitHub Actions
draft: false
repo: https://github.com/aryankahar31/setup-runx
marketplace: https://github.com/marketplace/actions/setup-runx
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action installs an immutable Runx release binary verified against its published SHA256SUMS manifest, caches `~/.runx/runtimes`, and optionally enforces `runx.lock`. It automates the setup of a deterministic project runtime environment by ensuring reproducible builds.
---


Version updated for **https://github.com/aryankahar31/setup-runx** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-runx) to find the latest changes.

## Action Summary

The GitHub Action installs an immutable Runx release binary verified against its published SHA256SUMS manifest, caches `~/.runx/runtimes`, and optionally enforces `runx.lock`. It automates the setup of a deterministic project runtime environment by ensuring reproducible builds.

## What's Changed

### setup-runx v1.0.0

The official GitHub Action for Runx, a Rust-powered, cross-platform portable runtime launcher.

**Features**

- Linux, macOS and Windows support.
- Exact Runx version installation.
- SHA-256 release artifact verification.
- Runtime caching.
- Locked runtime execution.
- Strict input validation.
- SHA-pinned third-party dependencies.
- Native Windows PowerShell support.

**Quick start**

```yaml
- uses: aryankahar31/setup-runx@v1
  with:
    version: '0.7.3'

- run: runx --version
```

For reproducible production workflows, pin the Action to its full commit SHA.

**Resources**

- Core project: https://github.com/aryankahar31/runx
- Integration examples: https://github.com/aryankahar31/runx-examples
- Action repository: https://github.com/aryankahar31/setup-runx
