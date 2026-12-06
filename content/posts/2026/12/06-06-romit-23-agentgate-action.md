---
title: AgentGate release gate
date: 2026-12-06 06:38:38 +00:00
tags:
  - romit-23
  - GitHub Actions
draft: false
repo: https://github.com/romit-23/agentgate-action
marketplace: https://github.com/marketplace/actions/agentgate-release-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action monitors changes to an LLM agent by scoring its performance against a golden dataset and adversarial security suite. It prevents pull requests from merging if there is a statistically significant regression in answer quality, tool use, retrieval, safety, cost, or latency. The action compares the new version with the base version using paired bootstrap tests and posts comments and checks for approval status.
---


Version updated for **https://github.com/romit-23/agentgate-action** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentgate-release-gate) to find the latest changes.

## Action Summary

This GitHub Action monitors changes to an LLM agent by scoring its performance against a golden dataset and adversarial security suite. It prevents pull requests from merging if there is a statistically significant regression in answer quality, tool use, retrieval, safety, cost, or latency. The action compares the new version with the base version using paired bootstrap tests and posts comments and checks for approval status.

## What's Changed

First release of the AgentGate release gate on the Marketplace.

It runs `romit-23/AgentGate/action@v0.1.0` and installs the gate from PyPI (`agentgate-ci` 0.1.0). On every PR that changes your agent, it scores the PR's version and the base's version on your golden dataset (and optionally a security suite). It compares them with a paired bootstrap, then posts one updating PR comment and an `AgentGate` check: block, warn, pass, or neutral.

- **Bring your own key:** `OPENAI_API_KEY`, `ANTHROPIC_API_KEY` or `GEMINI_API_KEY` as a repository secret. With no key, the gate is skipped at no cost.
- **Inputs:** `config`, `paths`, `repeats`, `no-cache`, `fail-on-warn`, `install-command`, `setup-command`, `python-version`, `github-token`.
- **Try the verdicts without a key:** `uvx --from agentgate-ci agentgate demo`.
- **Measured results:** https://github.com/romit-23/AgentGate/blob/main/docs/benchmarks/RESULTS.md. Dashboard: https://agentgate-dashboard.pages.dev
