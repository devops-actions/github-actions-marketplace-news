---
title: Sawbuck debt gate
date: 2026-12-31 18:09:45 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.4.10
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is a GitHub Action that automatically checks each change made by an agent to ensure compliance with rules. It ensures that changes do not break existing functionality or touch protected files, such as CI configurations or contracts. Sawbuck compares the source code of changes to the test suite and re-runs tests from the source edits alone to verify if a win was earned. The action helps maintain the integrity of the project by preventing unintended modifications.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.4.10**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that automatically checks each change made by an agent to ensure compliance with rules. It ensures that changes do not break existing functionality or touch protected files, such as CI configurations or contracts. Sawbuck compares the source code of changes to the test suite and re-runs tests from the source edits alone to verify if a win was earned. The action helps maintain the integrity of the project by preventing unintended modifications.

## What's Changed

- **A check that finds no tests says so.** When Node's test runner finds no tests, the check is now `inconclusive`
  (exit 3) and tells you that. It used to pass. The pull request check fails on it too, so a new Node project needs one
  test first, or `inconclusive: pass` in its workflow. `sawbuck attach` no longer says it can measure such a repo.

<!-- covers: #69 -->

