---
title: Agent-friendly score diff
date: 2027-01-01 11:01:56 +00:00
tags:
  - hsnice16
  - GitHub Actions
draft: false
repo: https://github.com/hsnice16/agent-friendly-action
marketplace: https://github.com/marketplace/actions/agent-friendly-score-diff
version: v0.1.19
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action checks AI agent readiness on every pull request by scoring the head commit and the base commit, and posts a comment with how the PR changes the repo's Agent Friendly Code score. It automates code quality checks without executing any code and uses a bundled scorer from `agent-friendly-code` for accurate results.
---


Version updated for **https://github.com/hsnice16/agent-friendly-action** to version **v0.1.19**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-friendly-score-diff) to find the latest changes.

## Action Summary

This GitHub Action checks AI agent readiness on every pull request by scoring the head commit and the base commit, and posts a comment with how the PR changes the repo's Agent Friendly Code score. It automates code quality checks without executing any code and uses a bundled scorer from `agent-friendly-code` for accurate results.

## What's Changed

### Fixed

- Claude Code's score now counts an `AGENTS.md` that `CLAUDE.md` imports mid-sentence or from `.claude/CLAUDE.md`, and resolves the import from the importing file's folder, as Claude Code does.
- Scoring the base no longer downloads the repo's Git LFS files.


