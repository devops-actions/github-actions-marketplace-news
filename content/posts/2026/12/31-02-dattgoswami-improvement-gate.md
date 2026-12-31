---
title: Improvement Gate
date: 2026-12-31 02:08:20 +00:00
tags:
  - dattgoswami
  - GitHub Actions
draft: false
repo: https://github.com/dattgoswami/improvement-gate
marketplace: https://github.com/marketplace/actions/improvement-gate
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Improvement Gate GitHub Action automates quality checks on pull requests by comparing code metrics against a baseline. It ensures that every change does not degrade the overall quality of the codebase, helping to maintain and improve project standards. The action supports various metric types such as line coverage, TODO counts, bundle size, and test counts, with options for minimum thresholds, maximum regressions, and error handling.
---


Version updated for **https://github.com/dattgoswami/improvement-gate** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/improvement-gate) to find the latest changes.

## Action Summary

The Improvement Gate GitHub Action automates quality checks on pull requests by comparing code metrics against a baseline. It ensures that every change does not degrade the overall quality of the codebase, helping to maintain and improve project standards. The action supports various metric types such as line coverage, TODO counts, bundle size, and test counts, with options for minimum thresholds, maximum regressions, and error handling.

## What's Changed

First release on the GitHub Marketplace. It works the same as v1.0.0, with a shorter description.

Improvement Gate fails a pull request when a number you care about gets worse. When the number gets better, that becomes the new baseline.

```yaml
- uses: dattgoswami/improvement-gate@v1
```

Setup guide: https://github.com/dattgoswami/improvement-gate#quick-start
