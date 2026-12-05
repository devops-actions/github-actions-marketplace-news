---
title: Sawbuck debt gate
date: 2026-12-05 22:39:37 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.2.14
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is an AI tool that automatically generates and checks rules and test cases based on your code changes in Git repositories. It helps you identify whether a win in a test was due to editing the source, the test itself, or the grader. Sawbuck keeps track of what changes were made by the agent and ensures they survive a source-only re-run, ensuring that only valid wins are counted. The tool also provides a check command to verify if your latest change earned you a win without using any models or external accounts.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.2.14**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is an AI tool that automatically generates and checks rules and test cases based on your code changes in Git repositories. It helps you identify whether a win in a test was due to editing the source, the test itself, or the grader. Sawbuck keeps track of what changes were made by the agent and ensures they survive a source-only re-run, ensuring that only valid wins are counted. The tool also provides a check command to verify if your latest change earned you a win without using any models or external accounts.

## What's Changed

- ci: pytest on the runners, so the Python claim runs there
- 0.2.14: a limit written down
- LIMITS: the test-script limit names the default contract too; only --strict sends the change back (run before it shipped; corrected words approved 2026-12-02 23:18)
- tests: the no-contract test-script limit is held by a test, and a default contract is in it too
- LIMITS: with no contract, the test script is the repo's word (proof-bench/script-text; words approved 2026-12-02)
- lock: sawbuck 0.2.13
