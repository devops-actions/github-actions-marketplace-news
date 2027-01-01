---
title: Acceptance Criteria Drift
date: 2027-01-01 01:55:09 +00:00
tags:
  - neknaut
  - GitHub Actions
draft: false
repo: https://github.com/neknaut/ac-drift
marketplace: https://github.com/marketplace/actions/acceptance-criteria-drift
version: v0.7.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `ac-drift` is a tool that compares two versions of acceptance criteria and identifies tests that still assert the old behavior. It helps catch discrepancies between the code and the tests, providing line-by-line diffs and evidence to guide developers in updating their test cases. The action supports various input formats and options for integration with CI pipelines, allowing for early detection of stale or outdated tests.
---


Version updated for **https://github.com/neknaut/ac-drift** to version **v0.7.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/acceptance-criteria-drift) to find the latest changes.

## Action Summary

`ac-drift` is a tool that compares two versions of acceptance criteria and identifies tests that still assert the old behavior. It helps catch discrepancies between the code and the tests, providing line-by-line diffs and evidence to guide developers in updating their test cases. The action supports various input formats and options for integration with CI pipelines, allowing for early detection of stale or outdated tests.

## What's Changed

**If you use 0.7.0, upgrade:** when many tests matched one change, it could hide stale ones.

### Fixed

- When more than 20 tests matched one change, 0.7.0 lowered those it could not tie to the criterion to low confidence, which hid them. A stale test need not share more than the value: for FastAPI's change from status 403 to 401 it hid 10 of the 20. Nothing is hidden now. Tied tests are shown in full and first, the others are listed as file and line, and they keep their confidence, so `--fail-on` counts them again.

### Changed

- The words that name a value ("status code 403", "870,000 iterations") no longer tie a test to a criterion, so fewer tests are shown in full.
- Each finding in the JSON has `tied`; `demoted` is gone.
- ac-drift is on PyPI: `pip install ac-drift` or `uvx ac-drift`. The README's links and image work there.
- Reading a large test suite takes about a third of the time: Django's 16,000 tests went from 31 to 10 seconds in one measurement, with the same results.

### Added

- A plugin icon, and the one host the plugin reaches (`api.github.com`, for criteria kept in issues) declared in `plugin.json`.

**Full changelog:** https://github.com/neknaut/ac-drift/compare/v0.7.0...v0.7.1
