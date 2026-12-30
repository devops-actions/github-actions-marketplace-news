---
title: GitHub Actions Supply-Chain, SHA-Pin & Node20 Gate
date: 2026-12-30 01:41:01 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/actions-supply-chain-gate
marketplace: https://github.com/marketplace/actions/github-actions-supply-chain-sha-pin-node20-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action, `node24`, is an offline, zero-dependency Node ESM CLI and action that audits GitHub Actions workflows and CI pipelines for supply-chain hijacks, mutable tags, deprecated runners, pwn-request RCE, script injection, and CI billing bombs. It uses 14 deterministic rules to identify issues such as SHA pinning, deprecated runners, and secret leakage. The action provides a summary in Markdown format and outputs SARIF reports for further analysis.
---


Version updated for **https://github.com/datadock-labs/actions-supply-chain-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-actions-supply-chain-sha-pin-node20-gate) to find the latest changes.

## Action Summary

The GitHub Action, `node24`, is an offline, zero-dependency Node ESM CLI and action that audits GitHub Actions workflows and CI pipelines for supply-chain hijacks, mutable tags, deprecated runners, pwn-request RCE, script injection, and CI billing bombs. It uses 14 deterministic rules to identify issues such as SHA pinning, deprecated runners, and secret leakage. The action provides a summary in Markdown format and outputs SARIF reports for further analysis.

## What's Changed

Offline GitHub Actions SHA-pinning, pull_request_target injection & Node 20 sunset gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-actions-supply-chain-gate.html
- Support: https://datadock-labs.github.io/support.html
