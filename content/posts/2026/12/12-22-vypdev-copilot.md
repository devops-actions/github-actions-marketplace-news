---
title: Copilot - Github with super powers
date: 2026-12-12 22:36:50 +00:00
tags:
  - vypdev
  - GitHub Actions
draft: false
repo: https://github.com/vypdev/copilot
marketplace: https://github.com/marketplace/actions/copilot-github-with-super-powers
version: v3.11.2
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  Copilot is a GitHub Action that automates various tasks, including issue management, branch creation and verification, pull request review, collaboration, and release processes. It combines a local CLI and web setup assistant to help teams organize work from issues to releases and hotfixes with optional AI capabilities for analysis and code changes.
---


Version updated for **https://github.com/vypdev/copilot** to version **v3.11.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/copilot-github-with-super-powers) to find the latest changes.

## Action Summary

Copilot is a GitHub Action that automates various tasks, including issue management, branch creation and verification, pull request review, collaboration, and release processes. It combines a local CLI and web setup assistant to help teams organize work from issues to releases and hotfixes with optional AI capabilities for analysis and code changes.

## What's Changed

<!-- copilot-deployment-publication operation-id="31384dc1-5bd1-4a7b-aeed-3ea7bc6260c6" production-sha="7df3a5682e39fff436489d423d2780aec05deb0a" -->
- Bound scratch Git initialization under runner contention in the Bugbot verifier and retained the pinned-verdict regression evidence (#1041, #1042).
- Installed the Ed25519 public trust anchor for the dormant Bugbot rollout on the Action-managed, checked and Bugbot-reviewed path (#1050, #1051). The private key remains in the maintainer's macOS Keychain.
