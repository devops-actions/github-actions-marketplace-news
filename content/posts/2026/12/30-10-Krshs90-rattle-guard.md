---
title: rattle-guard
date: 2026-12-30 10:57:20 +00:00
tags:
  - Krshs90
  - GitHub Actions
draft: false
repo: https://github.com/Krshs90/rattle-guard
marketplace: https://github.com/marketplace/actions/rattle-guard
version: v0.16.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `rattle-guard` is an action designed to verify Rust-like code contracts using Rattle. It checks that contract statements are strong enough and detects any weak or contradictory contracts, as well as builds that skip proofs. The tool also allows running proofs with Rattle and provides a way to check the importance of each proof in terms of security.
---


Version updated for **https://github.com/Krshs90/rattle-guard** to version **v0.16.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rattle-guard) to find the latest changes.

## Action Summary

`rattle-guard` is an action designed to verify Rust-like code contracts using Rattle. It checks that contract statements are strong enough and detects any weak or contradictory contracts, as well as builds that skip proofs. The tool also allows running proofs with Rattle and provides a way to check the importance of each proof in terms of security.

## What's Changed

A new home, and a report for spreadsheets. From here on, updates are small.

### Added
- **`--format csv`** writes findings as a table for spreadsheets and scripts, one row each. A cell that a spreadsheet could run as a formula gets a `'` in front, and hidden characters are shown. By [@ds0008](https://github.com/ds0008) in [#38](https://github.com/ProofGap/rattle-guard/pull/38).

### Changed
- **The project lives at [ProofGap/rattle-guard](https://github.com/ProofGap/rattle-guard) now,** and its site at [proofgap.github.io/rattle-guard](https://proofgap.github.io/rattle-guard/). Links that the program prints and files that `init` writes go there, and the old site forwards to the new one.
- **If you use the Action,** change `uses: Krshs90/rattle-guard@…` to `ProofGap/rattle-guard@…`.
- **The Docker image is `ghcr.io/proofgap/rattle-guard`.** The old one stays at 0.15.1.
- **Its name in the MCP Registry is `io.github.ProofGap/rattle-guard`.**
- The VS Code extension is the same one, so it updates by itself.
- Checks on a pull request use the same random files each time. New ones are tried once a week.

### Install

```sh
cargo install rattle-guard
```

**Full changelog:** https://github.com/ProofGap/rattle-guard/compare/v0.15.1...v0.16.0

