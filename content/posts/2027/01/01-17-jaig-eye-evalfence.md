---
title: evalfence
date: 2027-01-01 17:17:16 +00:00
tags:
  - jaig-eye
  - GitHub Actions
draft: false
repo: https://github.com/jaig-eye/evalfence
marketplace: https://github.com/marketplace/actions/evalfence
version: v0.2.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The evalfence GitHub Action and CLI automate regression testing for language model evaluations. It runs prompt or RAG evaluation suites on every pull request, compares them with the same suite on the main branch, and posts a report of changes with a confidence interval around each metric. This helps identify genuine drops in performance, even when noise is high, by providing a clear verdict and metrics indicating whether the suite has detectable power to catch small drops. The tool uses several trials per case, honest about noise levels, and provides detailed reports on detected regressions and inconclusive cases.
---


Version updated for **https://github.com/jaig-eye/evalfence** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/evalfence) to find the latest changes.

## Action Summary

The evalfence GitHub Action and CLI automate regression testing for language model evaluations. It runs prompt or RAG evaluation suites on every pull request, compares them with the same suite on the main branch, and posts a report of changes with a confidence interval around each metric. This helps identify genuine drops in performance, even when noise is high, by providing a clear verdict and metrics indicating whether the suite has detectable power to catch small drops. The tool uses several trials per case, honest about noise levels, and provides detailed reports on detected regressions and inconclusive cases.

## What's Changed


### Changed

- **Small suites can pass again.** 0.2.0 called an unchanged suite of fewer than about 122 cases
  *inconclusive*. When the scores look fine and the only problem is the number of cases, it now
  passes, and the report says once how large a problem a suite that size could miss. Scores too
  noisy to call, and suites under `min_cases`, are still *inconclusive*.
- A suite where some cases improved and none got worse no longer comes out *inconclusive*.


