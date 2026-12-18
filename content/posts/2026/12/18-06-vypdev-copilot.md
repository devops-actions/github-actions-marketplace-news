---
title: Copilot - Github with super powers
date: 2026-12-18 06:55:28 +00:00
tags:
  - vypdev
  - GitHub Actions
draft: false
repo: https://github.com/vypdev/copilot
marketplace: https://github.com/marketplace/actions/copilot-github-with-super-powers
version: v3.16.4
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  Copilot is an automated tool for GitHub repositories that organizes issues, reviews pull requests, automates branch management, and supports release and hotfix workflows. It combines a GitHub Action with a CLI and web setup assistant, offering features like issue forms, action-managed branches, review status updates, code diagnostics, work commands, drift notices, and branch synchronization. Copilot requires repository write authority for code-changing requests and verification before commit/push.
---


Version updated for **https://github.com/vypdev/copilot** to version **v3.16.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/copilot-github-with-super-powers) to find the latest changes.

## Action Summary

Copilot is an automated tool for GitHub repositories that organizes issues, reviews pull requests, automates branch management, and supports release and hotfix workflows. It combines a GitHub Action with a CLI and web setup assistant, offering features like issue forms, action-managed branches, review status updates, code diagnostics, work commands, drift notices, and branch synchronization. Copilot requires repository write authority for code-changing requests and verification before commit/push.

## What's Changed

<!-- copilot-deployment-publication operation-id="b6af7137-3fd1-4461-b5c6-7c9292ed5432" production-sha="f6be183e2b1950261c6b23d5fd4e24f1bebc12e2" -->
- Preserve the exit status and stability of full Jest coverage on macOS with Node 24 (#1087).
- Scope the real Git recovery fixture timeout so unrelated CI scheduling does not produce a generic five-second failure (#1211).
- Report the child-process timeout phase for the catalog CLI fixture (#1208). The historical cause remains unproven.
- Classify pre-branch SDD preparation failures by safe phase and typed category (#1215). The cause of the historical #1214 failure remains unproven.
