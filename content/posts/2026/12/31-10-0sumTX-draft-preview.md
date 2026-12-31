---
title: Deploy Solana Devnet Preview
date: 2026-12-31 10:40:30 +00:00
tags:
  - 0sumTX
  - GitHub Actions
draft: false
repo: https://github.com/0sumTX/draft-preview
marketplace: https://github.com/marketplace/actions/deploy-solana-devnet-preview
version: v1.14.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, Draft, automates the release process by checking Solana release scripts, replaying upgrade attempts locally or on a pull request preview, and providing detailed transaction logs. It helps reviewers test upgrades before deployment by comparing commands, handling missing transaction logs, and verifying that the reader can decode events.
---


Version updated for **https://github.com/0sumTX/draft-preview** to version **v1.14.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-solana-devnet-preview) to find the latest changes.

## Action Summary

This GitHub Action, Draft, automates the release process by checking Solana release scripts, replaying upgrade attempts locally or on a pull request preview, and providing detailed transaction logs. It helps reviewers test upgrades before deployment by comparing commands, handling missing transaction logs, and verifying that the reader can decode events.

## What's Changed

If you check several event readers in the same GitHub Actions job, Draft keeps a separate pull request comment for each source and reader path pair. A successful check for one reader can no longer hide a mismatch for another.

In verify mode, a repair at the same paths updates the existing comment. Changing either path starts a new history. The first event check after this upgrade also creates a new comment. Review the earlier thread for unresolved findings, including any combined Surfpool results.

[Event checks](https://github.com/0sumTX/draft-preview/blob/v1.14.3/GUIDE.md#compare-anchor-event-layouts) · [Candidate tests](https://github.com/0sumTX/draft-preview/actions/runs/52920800751) · [Changes](https://github.com/0sumTX/draft-preview/compare/v1.14.2...v1.14.3)

