---
title: rustparity
date: 2026-12-29 12:17:36 +00:00
tags:
  - CoshkaX
  - GitHub Actions
draft: false
repo: https://github.com/CoshkaX/rustparity
marketplace: https://github.com/marketplace/actions/rustparity
version: v0.7.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the verification of a Rust (PyO3) port of a Python function by comparing its behavior and performance against the original Python implementation. It generates inputs based on type hints, runs both implementations side by side, compares results with machine learning-aware tolerances, and reports first divergence along with timing tables.
---


Version updated for **https://github.com/CoshkaX/rustparity** to version **v0.7.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rustparity) to find the latest changes.

## Action Summary

This GitHub Action automates the verification of a Rust (PyO3) port of a Python function by comparing its behavior and performance against the original Python implementation. It generates inputs based on type hints, runs both implementations side by side, compares results with machine learning-aware tolerances, and reports first divergence along with timing tables.

## What's Changed

`pip install -U rustparity`

Some results may change: `strict_types=True` now tells `dict` from `OrderedDict` and the like, and values of different dtypes.

## Fixed: different results that passed

- **Two files with their own helpers.** When `old/mod.py` and `new/mod.py` both import the `helper.py` next to them, the second one got the first one's helper. That is an error now; `--impl-python python` keeps them apart.
- **Generators that reuse a buffer** were compared by its last state only.
- **`sys.exit()`** in the tested code ended the run with exit code 0 and no report.
- **Arrays against lists**: `np.array(["1", "a"])` matched `[1, "a"]`.
- `True` and `1` inside tuples in sets and dict keys.

## Also fixed

- `npt.NDArray[np.floating]` and `np.timedelta64` hints no longer end a whole `scan`.
- What the tested code prints no longer ends up inside JSON and Markdown reports.
- Sparse and conjugated torch tensors are compared.

The full list is in the [changelog](https://github.com/CoshkaX/rustparity/blob/main/CHANGELOG.md).
