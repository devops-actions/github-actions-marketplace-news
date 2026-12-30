---
title: Deploy Solana Devnet Preview
date: 2026-12-30 09:11:48 +00:00
tags:
  - 0sumTX
  - GitHub Actions
draft: false
repo: https://github.com/0sumTX/draft-preview
marketplace: https://github.com/marketplace/actions/deploy-solana-devnet-preview
version: v1.14.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Draft is a GitHub Action designed to check and prepare Solana programs for deployment. It helps verify release scripts, provides detailed transaction logs, and allows reviewers to preview upgrades locally or on devnet via pull requests. Draft also offers features like custom checks and replay of failed transactions, enabling better testing and debugging before deploying updates.
---


Version updated for **https://github.com/0sumTX/draft-preview** to version **v1.14.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-solana-devnet-preview) to find the latest changes.

## Action Summary

Draft is a GitHub Action designed to check and prepare Solana programs for deployment. It helps verify release scripts, provides detailed transaction logs, and allows reviewers to preview upgrades locally or on devnet via pull requests. Draft also offers features like custom checks and replay of failed transactions, enabling better testing and debugging before deploying updates.

## What's Changed

Run Draft from the root of a Solana Git checkout with Node.js 20 or later.

```sh
npx @0tx/cli preflight
```

Draft points to the file and line to review before your next release. It checks deploy commands, CLI pins, transaction readers, v0 builders and fixed rent estimates. It can also read local program headers. The scan runs locally without a wallet, build or validator.

### Which changes matter today?

The report shows the rollout stage of each Solana change using a December 29, 2026 snapshot. Check the current status on your target cluster before changing a release. A source match tells you what to test. [See what the scan covers](https://github.com/0sumTX/draft-preview/blob/v1.14.0/GUIDE.md#check-a-checkout).

For example, Draft flagged a v0 limit in our own viewer. A v1 transaction landed on devnet, but the viewer couldn't fetch its logs. [Here's how we reproduced it](https://github.com/0sumTX/draft-preview/blob/v1.14.0/GUIDE.md#when-a-transaction-lands-but-the-logs-disappear).

### Try a recorded comparison

```sh
npx @0tx/cli preflight --demo
```

In a local rehearsal with automatic resizing enabled and `ExtendProgram` disabled, CLI 4.4.2 left the old program installed. CLI 4.5.2 installed the same larger build. [See all six runs](https://github.com/0sumTX/draft-preview/tree/v1.14.0/examples/hello).

The existing `compat` command still works. GitHub reviews now distinguish a measured compute change from a behavior change when the candidate's checks pass and outcomes match. Enforcement stays the same.

[Ubuntu checks](https://github.com/0sumTX/draft-preview/actions/runs/52686818882) · [Full changes](https://github.com/0sumTX/draft-preview/compare/v1.13.0...v1.14.0)

