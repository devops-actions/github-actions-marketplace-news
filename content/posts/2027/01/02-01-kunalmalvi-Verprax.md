---
title: "Verprax"
date: 2027-01-02 01:39:32 +00:00
tags:
  - "kunalmalvi"
  - GitHub Actions
draft: false
repo: "https://github.com/kunalmalvi/Verprax"
marketplace: "https://github.com/marketplace/actions/verprax"
version: "v0.5.2"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "**Summary:** This GitHub Action uses a small Rust program to simulate running your tests against modified code, identifying bugs or failing tests. It then provides a list of tasks needed to fix the issue and repeat the process until a change is proven correct. This helps prevent regressions and ensures that your changes meet quality standards."
---


Version updated for **https://github.com/kunalmalvi/Verprax** to version **v0.5.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/verprax) to find the latest changes.

## Action Summary

**Summary:** This GitHub Action uses a small Rust program to simulate running your tests against modified code, identifying bugs or failing tests. It then provides a list of tasks needed to fix the issue and repeat the process until a change is proven correct. This helps prevent regressions and ensures that your changes meet quality standards.

## What's Changed

```bash
# Linux and macOS
curl -fsSL https://raw.githubusercontent.com/kunalmalvi/Verprax/main/get.sh | sh
```

Windows: download the `.zip` below and put `verprax.exe` on your `PATH`. You need `git`.


### Fixed
- The GitHub Action failed to build in a repository whose `rust-toolchain.toml` pins an older
  Rust, because that pin also chose the compiler for Verprax.

### Changed
- The README's claims about agent enforcement, dependencies, CI, stale builds and speed now say
  exactly what the code does, and show a complete pull request workflow.


