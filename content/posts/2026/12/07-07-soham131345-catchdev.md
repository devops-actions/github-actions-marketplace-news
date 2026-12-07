---
title: CatchDev Differential Verification
date: 2026-12-07 07:03:02 +00:00
tags:
  - soham131345
  - GitHub Actions
draft: false
repo: https://github.com/soham131345/catchdev
marketplace: https://github.com/marketplace/actions/catchdev-differential-verification
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  CatchDev automates the process of comparing base and current code bases against existing checks, identifying new and inherited failures. It helps in ensuring that changes do not break existing functionality by providing a deterministic evidence-based repair loop. The action supports various AI providers and offers features like verification, repair, and explanation to support an AI-driven development process.
---


Version updated for **https://github.com/soham131345/catchdev** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/catchdev-differential-verification) to find the latest changes.

## Action Summary

CatchDev automates the process of comparing base and current code bases against existing checks, identifying new and inherited failures. It helps in ensuring that changes do not break existing functionality by providing a deterministic evidence-based repair loop. The action supports various AI providers and offers features like verification, repair, and explanation to support an AI-driven development process.

## What's Changed

First public release of catch: tells you what your AI coding agent just broke

- Maps your diff to the tests it affects (AST import graph) and runs only those
- Re-runs failures against the pre-diff baseline, so new breakage is separated from pre-existing failures
- Checks newly added dependencies against PyPI for hallucinated packages
- GitHub Action, pre-commit hook, and a Claude Code skill

Install: pip install catchdev
