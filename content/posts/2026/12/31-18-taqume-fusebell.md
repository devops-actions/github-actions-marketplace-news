---
title: Fusebell gate
date: 2026-12-31 18:51:10 +00:00
tags:
  - taqume
  - GitHub Actions
draft: false
repo: https://github.com/taqume/fusebell
marketplace: https://github.com/marketplace/actions/fusebell-gate
version: gate-1.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the protection of Stellar smart accounts against hijacked npm packages by verifying their signatures on a blockchain. It ensures that only accounts with a second device can pay new recipients, with a daily limit and an extended wait time for larger transactions. The action is user-friendly, requiring no wallet or keys and providing real-time verification to detect and prevent attacks in less than 25 seconds after npm release.
---


Version updated for **https://github.com/taqume/fusebell** to version **gate-1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fusebell-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the protection of Stellar smart accounts against hijacked npm packages by verifying their signatures on a blockchain. It ensures that only accounts with a second device can pay new recipients, with a daily limit and an extended wait time for larger transactions. The action is user-friendly, requiring no wallet or keys and providing real-time verification to detect and prevent attacks in less than 25 seconds after npm release.

## What's Changed

Checks the lock file of npm, pnpm or Yarn before your packages are installed. It stops on releases younger than 72 hours, on files npm does not list, and on releases reported on Stellar testnet.

It needs no account, no key and no secret.

```yaml
- uses: actions/checkout@v6
- uses: taqume/fusebell@gate-1.3.0
```

This release runs version 1.3.0 of the npm package `fusebell`.
