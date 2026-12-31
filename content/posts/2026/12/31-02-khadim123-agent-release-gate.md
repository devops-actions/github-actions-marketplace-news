---
title: Agent Release Gate
date: 2026-12-31 02:04:14 +00:00
tags:
  - khadim123
  - GitHub Actions
draft: false
repo: https://github.com/khadim123/agent-release-gate
marketplace: https://github.com/marketplace/actions/agent-release-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Agent Release Gate (`argate`) automates the process of evaluating an AI agent's performance against a suite of test cases by comparing its output to a committed baseline from `main`. It ensures that any regressions in the agent's quality, safety, cost, or speed are caught before deployment. The action uses YAML-based gate configurations and HTTP agents to run tests, records detailed metrics, and blocks the build if any gating checks fail.
---


Version updated for **https://github.com/khadim123/agent-release-gate** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-release-gate) to find the latest changes.

## Action Summary

Agent Release Gate (`argate`) automates the process of evaluating an AI agent's performance against a suite of test cases by comparing its output to a committed baseline from `main`. It ensures that any regressions in the agent's quality, safety, cost, or speed are caught before deployment. The action uses YAML-based gate configurations and HTTP agents to run tests, records detailed metrics, and blocks the build if any gating checks fail.

## What's Changed

CLI + composite GitHub Action. Deterministic rules first, model judge where rules cannot decide, baseline comparison blocks quality/safety/cost/latency regressions. Bundled demo uses a deterministic stub judge, honestly labelled; real-LLM judge validation pending. 117 unittest tests pass.
