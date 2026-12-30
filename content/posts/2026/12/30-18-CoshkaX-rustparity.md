---
title: rustparity
date: 2026-12-30 18:12:45 +00:00
tags:
  - CoshkaX
  - GitHub Actions
draft: false
repo: https://github.com/CoshkaX/rustparity
marketplace: https://github.com/marketplace/actions/rustparity
version: v0.7.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, rustparity, automates the comparison of a Rust (PyO3) port of a Python function against its original version. It generates inputs from type hints and runs both implementations side by side, comparing results with machine learning-aware tolerances to detect behavior changes and measure performance improvements. The action helps ensure that the Rust port behaves similarly to the Python original and provides insights into speedups or potential issues.
---


Version updated for **https://github.com/CoshkaX/rustparity** to version **v0.7.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rustparity) to find the latest changes.

## Action Summary

This GitHub Action, rustparity, automates the comparison of a Rust (PyO3) port of a Python function against its original version. It generates inputs from type hints and runs both implementations side by side, comparing results with machine learning-aware tolerances to detect behavior changes and measure performance improvements. The action helps ensure that the Rust port behaves similarly to the Python original and provides insights into speedups or potential issues.

## What's Changed

`pip install -U rustparity`

- **False PASS fixed**: a generator that yields one 0-d object array (`np.array({...}, dtype=object)`) again and again was still compared by its last state only.
- `in_python`: a process that crashes while loading a module is replaced at once. The next call to another function in it failed.
- `check_class` lists up to 10 different failures instead of 5 (`max_reported`).

The full list is in the [changelog](https://github.com/CoshkaX/rustparity/blob/main/CHANGELOG.md).
