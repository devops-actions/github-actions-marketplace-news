---
title: AgentGate release gate
date: 2026-12-06 22:52:18 +00:00
tags:
  - romit-23
  - GitHub Actions
draft: false
repo: https://github.com/romit-23/agentgate-action
marketplace: https://github.com/marketplace/actions/agentgate-release-gate
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the evaluation of LLM agents by comparing their performance against a baseline on a golden dataset and an adversarial security suite. It blocks pull requests if the agent's answer quality, tool use, retrieval, safety, cost, or latency show statistically significant regressions against predefined thresholds.
---


Version updated for **https://github.com/romit-23/agentgate-action** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentgate-release-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the evaluation of LLM agents by comparing their performance against a baseline on a golden dataset and an adversarial security suite. It blocks pull requests if the agent's answer quality, tool use, retrieval, safety, cost, or latency show statistically significant regressions against predefined thresholds.

## What's Changed

Runs `romit-23/AgentGate/action@v0.2.0` (agentgate-ci 0.2.0 on PyPI).

**New: optional `dashboard-url` input.** Upload each verdict to the AgentGate website (https://agentgate-ci.pages.dev) to keep per-repository history with trend charts. Needs `permissions: id-token: write` in the workflow and the AgentGate CI GitHub App on the repository. Only scores, latency and cost are sent, never prompts or answers. A failed upload adds one line to the PR comment and never changes the verdict. Leave it empty (the default) and nothing changes from 0.1.0.

`v0` now points at this release.
