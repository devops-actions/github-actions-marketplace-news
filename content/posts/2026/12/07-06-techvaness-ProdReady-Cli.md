---
title: ProdReady Score
date: 2026-12-07 06:56:27 +00:00
tags:
  - techvaness
  - GitHub Actions
draft: false
repo: https://github.com/techvaness/ProdReady-Cli
marketplace: https://github.com/marketplace/actions/prodready-score
version: v0.2.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary of prodready GitHub Action:**
  
  prodready is an open-source tool that automates common issues found in production-ready repositories, such as missing tests, outdated dependencies, and incorrect configurations. It checks various areas of a repository to ensure readiness for deployment, providing insights and fixes directly from the command line without requiring upload or configuration. The action is designed to help developers quickly identify and address these issues before deploying their applications, ensuring higher quality and reliability in production environments.
---


Version updated for **https://github.com/techvaness/ProdReady-Cli** to version **v0.2.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/prodready-score) to find the latest changes.

## Action Summary

**Summary of prodready GitHub Action:**

prodready is an open-source tool that automates common issues found in production-ready repositories, such as missing tests, outdated dependencies, and incorrect configurations. It checks various areas of a repository to ensure readiness for deployment, providing insights and fixes directly from the command line without requiring upload or configuration. The action is designed to help developers quickly identify and address these issues before deploying their applications, ensuring higher quality and reliability in production environments.

## What's Changed

**Security release. Please upgrade.** Details, reproductions and the threat model are in [docs/security-audit.md](https://github.com/techvaness/ProdReady-Cli/blob/main/docs/security-audit.md).

## Fixed

- **Scanning a folder no longer runs programs from its `.git/config`** (High). A folder that arrived with its `.git` directory, for example from an archive or a shared drive, could set `core.fsmonitor` or a filter driver and run code on the machine that scanned it. Fresh `git clone`s, including the action's checkout, were never affected.
- The action only updates its own pull request comment, so a comment planted by someone else can no longer hide or fake the report.
- The action runs the exact `prodready-cli` version released with it, instead of npm's `latest`.
- Symlinks that lead outside the scanned folder are no longer followed, and large files are no longer loaded whole into memory.
- File names can no longer inject links, images, HTML or @mentions into the Markdown report, or escape sequences into the terminal.
- The npm publish workflow runs only pinned actions and tools.

## Upgrade

- **CLI:** `npx prodready-cli@latest` (0.2.2)
- **Action:** `uses: techvaness/ProdReady-Cli@v0` already runs 0.2.2. Nothing to change. and large files are no longer loaded whole into memory.
- File names can no longer inject links, images, HTML or @mentions into the Markdown report, or escape sequences into the terminal.
- The npm publish workflow runs only pinned actions and tools.

## Upgrade

- **CLI:** `npx prodready-cli@latest` (0.2.2)
- **Action:** `uses: techvaness/ProdReady-Cli@v0` already runs 0.2.2. Nothing to change.
