---
title: Sawbuck debt gate
date: 2026-12-08 14:42:06 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.2.16
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is an AI tool that automatically generates and verifies tests for Claude Code, ensuring that changes to the agent's code are verified by running only on the source modifications, preventing "gamed" results. It helps ensure that wins come from code changes rather than editing or testing alone. The tool keeps track of what was reverted during a failed attempt and ensures that only valid changes pass verification.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.2.16**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is an AI tool that automatically generates and verifies tests for Claude Code, ensuring that changes to the agent's code are verified by running only on the source modifications, preventing "gamed" results. It helps ensure that wins come from code changes rather than editing or testing alone. The tool keeps track of what was reverted during a failed attempt and ensures that only valid changes pass verification.

## What's Changed

- 0.2.16: only you turn the ask on
- fix: of two rules with one name, the last decides the ask, and contract --ask sets that one (the read of 60a50b5)
- fix: a rule asks only as the turn's start has the contract, so an agent's standing edit cannot turn the ask on (the second 0.2.15 read's finding; the 0.2.15 limit line and its test go)
- lock: sawbuck 0.2.15
