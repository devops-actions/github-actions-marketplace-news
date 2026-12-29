---
title: Agent-friendly score diff
date: 2026-12-29 17:41:54 +00:00
tags:
  - hsnice16
  - GitHub Actions
draft: false
repo: https://github.com/hsnice16/agent-friendly-action
marketplace: https://github.com/marketplace/actions/agent-friendly-score-diff
version: v0.1.18
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action checks AI agent readiness on every pull request by scoring the PR head and base commit with a bundled scorer, updating comments to reflect changes in Agent Friendly Code scores. It provides options to post comments only when check scores change or automatically post them always. The action is self-contained and reads files instead of executing code, using the GitHub API.
---


Version updated for **https://github.com/hsnice16/agent-friendly-action** to version **v0.1.18**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-friendly-score-diff) to find the latest changes.

## Action Summary

The GitHub Action checks AI agent readiness on every pull request by scoring the PR head and base commit with a bundled scorer, updating comments to reflect changes in Agent Friendly Code scores. It provides options to post comments only when check scores change or automatically post them always. The action is self-contained and reads files instead of executing code, using the GitHub API.

## What's Changed

### Fixed

- A repo whose folders link to one another many times no longer stalls the scorer.
- A `.gitignore` line that isn't a valid pattern is skipped instead of failing the size check.

