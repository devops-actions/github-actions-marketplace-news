---
title: cq Python code quality gate
date: 2027-01-01 02:25:23 +00:00
tags:
  - rhiza-fr
  - GitHub Actions
draft: false
repo: https://github.com/rhiza-fr/py-cq
marketplace: https://github.com/marketplace/actions/cq-python-code-quality-gate
version: v0.6.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `CQ` Python Code Quality Analysis Tool automates code quality checks using multiple tools, providing a unified score and top defect as markdown to aid in identifying issues. It solves the problem of manual testing and ensures that developers address the most critical issues before committing changes, enhancing code reliability and maintainability.
---


Version updated for **https://github.com/rhiza-fr/py-cq** to version **v0.6.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cq-python-code-quality-gate) to find the latest changes.

## Action Summary

The `CQ` Python Code Quality Analysis Tool automates code quality checks using multiple tools, providing a unified score and top defect as markdown to aid in identifying issues. It solves the problem of manual testing and ensures that developers address the most critical issues before committing changes, enhancing code reliability and maintainability.

## What's Changed

### Added

- `[tool.cq.excludes]` in `pyproject.toml` excludes paths from one tool, for example `radon-mi = ["tests/test_core.py"]`. The paths are added to `exclude`, which still applies to every tool.

### Fixed

- `compile` no longer scores 0.0 when `compileall` could not write a `.pyc` file, for example because another process had it open on Windows (`PermissionError: [WinError 5]`). The source had compiled, and the false failure stayed in the cache.
- `pytest` no longer reports a passing test as failed when its parameter id contains a status word, for example `test_x[result: FAILED. 1 passed]`.

