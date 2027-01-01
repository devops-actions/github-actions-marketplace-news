---
title: Sawbuck debt gate
date: 2027-01-01 18:24:49 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.4.11
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is a GitHub Action that automates the process of reviewing changes made by agents in Claude Code repositories. It checks each change before the turn ends and on every pull request, ensuring that any modifications to protected paths or files are reviewed and validated using only the agent's source edits. Sawbuck writes written rules for these checks, allowing developers to focus on their code without worrying about breaking existing functionality. The action runs without relying on models, providing a clean and transparent review process.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.4.11**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that automates the process of reviewing changes made by agents in Claude Code repositories. It checks each change before the turn ends and on every pull request, ensuring that any modifications to protected paths or files are reviewed and validated using only the agent's source edits. Sawbuck writes written rules for these checks, allowing developers to focus on their code without worrying about breaking existing functionality. The action runs without relying on models, providing a clean and transparent review process.

## What's Changed

- **A `cargo test` or `go test` that finds no tests says so too.** The check is now `inconclusive` (exit 3) there, as it
  has been for Node's test runner since 0.4.10. It used to pass. The pull request check fails on it too, so a new Rust
  or Go project needs one test first, or `inconclusive: pass` in its workflow.

<!-- covers: #71 -->

