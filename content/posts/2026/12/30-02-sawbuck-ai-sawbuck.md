---
title: Sawbuck debt gate
date: 2026-12-30 02:28:20 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.4.9
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck automates the process of verifying that changes to a repository do not break existing functionality or protected files. It ensures that any changes made by an agent are tested in isolation and provides written rules for future reference, helping ensure code quality and reliability.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.4.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck automates the process of verifying that changes to a repository do not break existing functionality or protected files. It ensures that any changes made by an agent are tested in isolation and provides written rules for future reference, helping ensure code quality and reliability.

## What's Changed

- **The line that approves a release says where it goes:** in the chat with Claude, not in a terminal. When a session
  can't take a release's tag back, it now gives you only the two ways to do that yourself, and no longer offers
  `sawbuck release ask`, which asks for a yes to the release.
- **An automatic release first reads your answer back.** If the answer that turned automatic releases on is no longer in
  its session's transcript, nothing goes out and you're asked again. Claude Code deletes old transcripts, after 30 days
  unless you set `cleanupPeriodDays`.

<!-- covers: #65, #67, #68 -->

