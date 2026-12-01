---
title: drain-scan
date: 2026-12-01 22:51:36 +00:00
tags:
  - secrypta
  - GitHub Actions
draft: false
repo: https://github.com/secrypta/drain-scan
marketplace: https://github.com/marketplace/actions/drain-scan
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The drain-scan action is a static linter that identifies security vulnerabilities in smart-contract wallets and accounts by scanning their code. It detects patterns such as unbounded approvals, lingering allowances, unsafe signature/permit validation, controlled delegatecalls, allowlist-less account execution, unpinned external-code trust, and ungoverned upgradeability. The action provides executable proof-of-concept (PoC) fixtures for each finding, along with a fix pointer to help developers address issues. It is designed to focus on wallet/account code only, providing sharp rules and low false positives compared to general smart-contract analyzers.
---


Version updated for **https://github.com/secrypta/drain-scan** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/drain-scan) to find the latest changes.

## Action Summary

The drain-scan action is a static linter that identifies security vulnerabilities in smart-contract wallets and accounts by scanning their code. It detects patterns such as unbounded approvals, lingering allowances, unsafe signature/permit validation, controlled delegatecalls, allowlist-less account execution, unpinned external-code trust, and ungoverned upgradeability. The action provides executable proof-of-concept (PoC) fixtures for each finding, along with a fix pointer to help developers address issues. It is designed to focus on wallet/account code only, providing sharp rules and low false positives compared to general smart-contract analyzers.

## What's Changed

A static linter for drain surfaces in smart-contract wallets and accounts: smart wallets, ERC-4337 (account-abstraction) accounts, EIP-7702 delegates, and multisigs. It flags the code-level patterns through which wallet funds get drained, such as unbounded approvals, lingering allowances, unsafe signature and permit validation, controlled delegatecall, allowlist-less account execution, unpinned external-code trust, and ungoverned upgradeability. It is narrow by design: it scans wallet and account code only, which keeps the rules sharp and false positives low. It is not a general smart-contract analyzer, and wallet-UX or transaction-time drains (phishing, address poisoning, blind-sign) are out of scope.

How it is validated (the central claim):
- Every rule is anchored to a real, publicly-documented drain, with an executable proof-of-concept in the public wallet-harness corpus, and is proven not to fire on genuinely-safe real code.
- Zero false positives on the labeled safe corpus is a hard ship requirement, held above recall: each rule is proven silent across vendored OpenZeppelin, Solady, and Uniswap Permit2 at their canonical versions, and a rule that fires on any of them is not shipped. The invariant is precision 1.0 on the labeled safe corpus, a design constraint rather than a marketing number.
- Real incidents the rules re-discover include Parity multisig, Audius governance, Tornado Cash governance, NFTTrader, the Inferno Drainer EIP-7702 batch, a Lixir forged permit, the Bybit cold-wallet delegatecall operation flag, and PAID Network. Proof level is recorded per fixture and honest about its limits (incident-level where the public transaction is pinned, mechanism or class-level where full calldata was never public).
- Where a real incident cannot be caught without a false positive on canonical safe code, drain-scan records it as a documented non-fit rather than widening a rule and breaking the 0-FP invariant.

Output: colorized terminal, plus json, sarif, and html reports. A non-zero exit on any finding drops it straight into CI. A clean scan is not a general security guarantee.

New in v0.2.0:
- Usable as a composite GitHub Action: uses: secrypta/drain-scan@v0.2.0, with inputs for path, root, exclude, remappings, fail-on, sarif, and on-compile-error, a 0 / 1 / 2 exit contract, the official solc 0.8.x pinned by sha256, optional SARIF upload to GitHub code scanning, and a self-test workflow.
- Compile-path handling for multi-file projects: scan --root DIR resolves imports via foundry.toml remappings, remappings.txt, an optional --remappings file, and node_modules or lib include paths, rejecting anything that leaves the root; plus scan --exclude GLOB. Detectors, rules, and verdicts are unchanged (validation output is byte-identical, and without --root the solc command line is unchanged).

MIT licensed. Runs on Python with solc (via solc-select) and Semgrep. No Slither.
