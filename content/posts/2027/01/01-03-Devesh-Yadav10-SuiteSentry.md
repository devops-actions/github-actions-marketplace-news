---
title: SuiteSentry
date: 2027-01-01 03:05:34 +00:00
tags:
  - Devesh-Yadav10
  - GitHub Actions
draft: false
repo: https://github.com/Devesh-Yadav10/SuiteSentry
marketplace: https://github.com/marketplace/actions/suitesentry
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SuiteSentry compares two JUnit XML inventories and identifies missing, skipped, and added tests. It helps automate the process of verifying test suite consistency across CI shards, ensuring that all expected tests are executed. The action is particularly useful for detecting regressions or changes in the test suite without running tests themselves.
---


Version updated for **https://github.com/Devesh-Yadav10/SuiteSentry** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/suitesentry) to find the latest changes.

## Action Summary

SuiteSentry compares two JUnit XML inventories and identifies missing, skipped, and added tests. It helps automate the process of verifying test suite consistency across CI shards, ensuring that all expected tests are executed. The action is particularly useful for detecting regressions or changes in the test suite without running tests themselves.

## What's Changed

## SuiteSentry v0.1.0

The first public release of SuiteSentry, a lightweight, offline Python CLI for detecting silent test regressions in CI pipelines.

### Features
- Detect missing, newly skipped and newly added tests.
- Compare JUnit XML reports across builds.
- Detect missing test shards.
- Create portable baseline snapshots.
- Reusable GitHub Action integration.
- Zero external runtime dependencies.

### Installation

```bash
pip install suitesentry
```

[Available on PyPI](https://pypi.org/project/suitesentry/)

Contributions, feedback and real-world CI integrations are welcome.
