---
title: diffmap — PR Blast-Radius Analyzer
date: 2026-12-31 01:59:49 +00:00
tags:
  - YigithanFirat
  - GitHub Actions
draft: false
repo: https://github.com/YigithanFirat/diffmap
marketplace: https://github.com/marketplace/actions/diffmap-pr-blast-radius-analyzer
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **diffmap** is an AST-based tool that analyzes TypeScript, JavaScript, Python, Go, and Rust codebases to provide a clear symbol dependency graph, risk summary, affected test list, and interactive HTML impact map. It helps teams understand the blast radius of changes in Pull Requests by identifying which modules, routes, and callers depend on changed symbols. The action automates this analysis process and can be used in GitHub workflows to post visual impact maps on PRs and run only affected tests first for faster CI feedback.
---


Version updated for **https://github.com/YigithanFirat/diffmap** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/diffmap-pr-blast-radius-analyzer) to find the latest changes.

## Action Summary

**diffmap** is an AST-based tool that analyzes TypeScript, JavaScript, Python, Go, and Rust codebases to provide a clear symbol dependency graph, risk summary, affected test list, and interactive HTML impact map. It helps teams understand the blast radius of changes in Pull Requests by identifying which modules, routes, and callers depend on changed symbols. The action automates this analysis process and can be used in GitHub workflows to post visual impact maps on PRs and run only affected tests first for faster CI feedback.

## What's Changed

## diffmap v0.2.0 — Go & Rust Support + README Visual + npm Release Prep

`diffmap` now supports **5 ecosystems out of the box**: **TypeScript, JavaScript, Python, Go, and Rust** — zero LLM required, 100% local & deterministic.

### What's New
- **Go AST & `go.mod` Module Engine**: Extracts functions, receiver methods (`Type.Method`), structs, interfaces, and `const`/`var` declarations; resolves `go.mod` module imports and automatically links same-package `*_test.go` files to sibling `.go` files.
- **Rust AST & `Cargo.toml` Crate Engine**: Extracts `pub`/private functions, async functions, structs, enums, traits, and `impl` methods (`Type.method`); resolves `mod`, `use crate::`/`super::`/`self::`, multi-line/grouped `use`, `pub use` barrel re-exports, and `Cargo.toml` crate names for `tests/*.rs`.
- **README Hero Visual**: Added a crisp vector preview (`docs/preview.svg`) of `diffmap`'s interactive HTML blast-radius graph and inspector UI.
- **npm Publish Automation**: Added `prepublishOnly` verification and `.github/workflows/release.yml` for automated publishing on GitHub Releases.

### Quick Start
```bash
npx diffmap main..HEAD
npx diffmap main..HEAD --format html -o impact.html
```

See [CHANGELOG.md](https://github.com/YigithanFirat/diffmap/blob/main/CHANGELOG.md) for full details.

