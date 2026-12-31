---
title: Deploy Solana Devnet Preview
date: 2026-12-31 01:57:03 +00:00
tags:
  - 0sumTX
  - GitHub Actions
draft: false
repo: https://github.com/0sumTX/draft-preview
marketplace: https://github.com/marketplace/actions/deploy-solana-devnet-preview
version: v1.14.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `Draft`, helps developers check their Solana release scripts by verifying that the deployed program matches the local build. It also provides tools to rehearse upgrades and compares different deployment commands. The action supports various checks such as comparing old and new deploy steps, testing event decoding, checking test execution, diagnosing compute differences, and identifying account conflicts.
---


Version updated for **https://github.com/0sumTX/draft-preview** to version **v1.14.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-solana-devnet-preview) to find the latest changes.

## Action Summary

This GitHub Action, `Draft`, helps developers check their Solana release scripts by verifying that the deployed program matches the local build. It also provides tools to rehearse upgrades and compares different deployment commands. The action supports various checks such as comparing old and new deploy steps, testing event decoding, checking test execution, diagnosing compute differences, and identifying account conflicts.

## What's Changed

When a Surfpool run mixes v1 transactions with older formats, Draft now shows which requests it could not check. A v1 transaction no longer hides the conflict comparison for otherwise eligible legacy and v0 pairs.

For example, a run with ten matched swaps and one v1 transaction can still show all 45 matched pairs. The same review identifies the unchecked v1 request by number. Draft does not decode v1 account locks or estimate a compute delta for that transaction.

- The Action and reusable workflow expose `surfpool-contention-skipped`, the count of observed successful transactions with unreadable account access. Check the review for unconfirmed requests separately.
- Missing status or logs leave the trace incomplete. A zero skipped count alone cannot prove a comparison ran.
- JavaScript and TypeScript preflight checks now look for a block or transaction read before flagging a version setting. Custom readers can escape the scan.

[Account conflict checks](https://github.com/0sumTX/draft-preview/blob/v1.14.2/GUIDE.md#account-conflicts) · [Ubuntu checks](https://github.com/0sumTX/draft-preview/actions/runs/52858395100) · [Full changes](https://github.com/0sumTX/draft-preview/compare/v1.14.1...v1.14.2)

