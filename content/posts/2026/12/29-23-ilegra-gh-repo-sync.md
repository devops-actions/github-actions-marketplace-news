---
title: Multi-Platform Git Sync
date: 2026-12-29 23:31:35 +00:00
tags:
  - ilegra
  - GitHub Actions
draft: false
repo: https://github.com/ilegra/gh-repo-sync
marketplace: https://github.com/marketplace/actions/multi-platform-git-sync
version: v1.1.12
dependentsNumber: "?"
actionType: Docker
actionSummary: |
  The GitHub Repository Sync (gh-repo-sync) is an open-source tool designed to synchronize Git repositories between different platforms, such as Azure DevOps and GitHub. It preserves commit authors, handles exclusive path filtering, and supports branch mapping, ensuring a seamless cross-platform sync process without unintended side effects. The action automates the migration of entire repositories or specific branches, while also automatically suppressing GitHub Actions workflows during pushes to maintain stability.
---


Version updated for **https://github.com/ilegra/gh-repo-sync** to version **v1.1.12**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/multi-platform-git-sync) to find the latest changes.

## Action Summary

The GitHub Repository Sync (gh-repo-sync) is an open-source tool designed to synchronize Git repositories between different platforms, such as Azure DevOps and GitHub. It preserves commit authors, handles exclusive path filtering, and supports branch mapping, ensuring a seamless cross-platform sync process without unintended side effects. The action automates the migration of entire repositories or specific branches, while also automatically suppressing GitHub Actions workflows during pushes to maintain stability.

## What's Changed

### 🐛 Bug Fixes
- use fully qualified branch refspecs for push and prune (#59) (sync)

### 🧰 Maintenance & CI
- bump version to 1.1.12 [skip ci] (release)

