---
title: SuiteSentry
date: 2027-01-01 18:41:22 +00:00
tags:
  - Devesh-Yadav10
  - GitHub Actions
draft: false
repo: https://github.com/Devesh-Yadav10/SuiteSentry
marketplace: https://github.com/marketplace/actions/suitesentry
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SuiteSentry automates the comparison of JUnit XML inventories across files and CI shards, identifying missing tests, newly skipped tests, and added tests. It helps in detecting issues with test execution and provides a clear report on discrepancies between two runs. The action is particularly useful for continuous integration environments where developers can ensure that all expected tests are executed and to monitor the health of their test suites.
---


Version updated for **https://github.com/Devesh-Yadav10/SuiteSentry** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/suitesentry) to find the latest changes.

## Action Summary

SuiteSentry automates the comparison of JUnit XML inventories across files and CI shards, identifying missing tests, newly skipped tests, and added tests. It helps in detecting issues with test execution and provides a clear report on discrepancies between two runs. The action is particularly useful for continuous integration environments where developers can ensure that all expected tests are executed and to monitor the health of their test suites.

## What's Changed

SuiteSentry 0.2.0 adds safeguards for baseline snapshots and new ways to read comparison results in CI.

## What changed

- Check expected XML shards with `suitesentry-baseline --manifest` before saving a snapshot. Incomplete runs fail without replacing an existing baseline.
- Use `--markdown` for a summary with counts and up to five examples per category, or `--compact-json` for single-line output.
- Get clearer diagnostics for missing shards, empty reports and identical comparison paths.
- Explore [reporter examples](https://github.com/Devesh-Yadav10/SuiteSentry/tree/v0.2.0/examples/reporters) for Gradle, Playwright, Vitest, Go and .NET.

## Install or upgrade

Python 3.10 or newer is required.

~~~sh
python -m pip install --upgrade suitesentry==0.2.0
suitesentry --help
suitesentry-baseline --help
~~~

[PyPI](https://pypi.org/project/suitesentry/0.2.0/) · [Quick start](https://github.com/Devesh-Yadav10/SuiteSentry/wiki) · [Full changelog](https://github.com/Devesh-Yadav10/SuiteSentry/compare/v0.1.0...v0.2.0)

Thank you to everyone who contributed code, tests, examples and feedback.
