---
title: Kida Report
date: 2027-01-01 11:11:11 +00:00
tags:
  - lbliii
  - GitHub Actions
draft: false
repo: https://github.com/lbliii/kida
marketplace: https://github.com/marketplace/actions/kida-report
version: v0.17.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the rendering of HTML from Python data using Kida, a Python template engine that escapes text by default. It helps in managing templates and blocks within the same file or across multiple files, providing options to validate call signatures for better code maintainability and debugging.
---


Version updated for **https://github.com/lbliii/kida** to version **v0.17.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kida-report) to find the latest changes.

## Action Summary

This GitHub Action automates the rendering of HTML from Python data using Kida, a Python template engine that escapes text by default. It helps in managing templates and blocks within the same file or across multiple files, providing options to validate call signatures for better code maintainability and debugging.

## What's Changed


# v0.17.0

**Released** 2026-12-31.

## Upgrading

**The bytecode cache ABI tag changed. Rebuild sealed or precompiled template bundles with Kida 0.17.0 before deploying this version.** Old bundles are rejected because they no longer match the runtime.

Projects with a dependency range that excludes 0.17 need to raise that upper bound.

## Added

- Opt-in `kida.render_stats()` counts render work: `imports_requested`, `imports_cached`, `templates_executed`, `macro_wrappers_built`, and `includes_resolved`. Use it as a context manager to write render-cost budget tests. `kida.get_render_stats()` returns the active collector.
- New import lint warning `K-WARN-004` reports duplicate imports of the same source template in one file.
- New import lint warning `K-WARN-005` reports `with context` imports without an inline justification.
- `Environment(strict_warnings=True)` and `kida check --strict-warnings` treat `K-WARN-*` warnings as errors.

## Fixed

- `{% from ... import ... %}` and local `{% def %}` calls no longer leave a reference cycle between the render context and compiled component closures. Repeated renders can reclaim that state by refcounting instead of waiting for cyclic GC.


