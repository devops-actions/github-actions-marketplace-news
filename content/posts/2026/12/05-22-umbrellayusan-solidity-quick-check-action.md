---
title: Crypto Winter Solidity Quick Check
date: 2026-12-05 22:21:37 +00:00
tags:
  - umbrellayusan
  - GitHub Actions
draft: false
repo: https://github.com/umbrellayusan/solidity-quick-check-action
marketplace: https://github.com/marketplace/actions/crypto-winter-solidity-quick-check
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Crypto Winter Solidity Quick Check GitHub Action automates ten lightweight Solidity checks in a GitHub repository. It uses the checked-out workspace without making network requests and runs locally on Node.js 20 or newer on GitHub-hosted runners. The action supports filtering failures based on High, Medium, and Info severity levels, skips certain directories, and provides line-oriented heuristics for manual triage.
---


Version updated for **https://github.com/umbrellayusan/solidity-quick-check-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crypto-winter-solidity-quick-check) to find the latest changes.

## Action Summary

The Crypto Winter Solidity Quick Check GitHub Action automates ten lightweight Solidity checks in a GitHub repository. It uses the checked-out workspace without making network requests and runs locally on Node.js 20 or newer on GitHub-hosted runners. The action supports filtering failures based on High, Medium, and Info severity levels, skips certain directories, and provides line-oriented heuristics for manual triage.

## What's Changed

## Solidity Quick-Check Action v1.0.0

Zero-dependency **Node 24** GitHub Action that statically scans `.sol` contracts for 10 common SWC vulnerability patterns (`reentrancy`, `tx.origin`, unchecked low-level calls, arbitrary `delegatecall`, unguarded `mint`/`burn`/`withdraw`, spot AMM oracle usage, floating pragma, `selfdestruct`, and more) and writes a clean summary table directly to `$GITHUB_STEP_SUMMARY`.

- **Zero external npm dependencies** & **zero telemetry** — your contract code never leaves your GitHub Actions runner.
- Optional `fail-on-high: 'true'` gate for CI pull-request enforcement.
- Browser-local zero-upload edition & 6-chain EVM security portal: https://crypto-winter.xyz/en/tools/solidity-check/
