---
title: Webhook HMAC, Replay-Guard & Financial Money-Math Gate
date: 2026-12-30 02:27:11 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/webhook-hmac-money-gate
marketplace: https://github.com/marketplace/actions/webhook-hmac-replay-guard-financial-money-math-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  **Summary:** This GitHub Action and standalone CLI tool, **Webhook HMAC, Replay-Guard & Financial Money-Math Gate**, offers a comprehensive security solution for webhooks. It blocks forged requests by ensuring proper HMAC verification, mitigates replay attacks with timestamp checks, prevents duplicate payment charges through idempotency checks, and ensures financial precision using IEEE-754 floating-point math. The tool generates SARIF reports, CSVs, and JSON files detailing security findings and outputs them to GitHub Step Summary for easy review. It also supports configuration options such as rule exclusions and strict mode for higher severity violations.
---


Version updated for **https://github.com/datadock-labs/webhook-hmac-money-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/webhook-hmac-replay-guard-financial-money-math-gate) to find the latest changes.

## Action Summary

**Summary:** This GitHub Action and standalone CLI tool, **Webhook HMAC, Replay-Guard & Financial Money-Math Gate**, offers a comprehensive security solution for webhooks. It blocks forged requests by ensuring proper HMAC verification, mitigates replay attacks with timestamp checks, prevents duplicate payment charges through idempotency checks, and ensures financial precision using IEEE-754 floating-point math. The tool generates SARIF reports, CSVs, and JSON files detailing security findings and outputs them to GitHub Step Summary for easy review. It also supports configuration options such as rule exclusions and strict mode for higher severity violations.

## What's Changed

Offline webhook HMAC, timing-safe replay-guard & IEEE-754 financial money-math gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-webhook-hmac-money-gate.html
- Support: https://datadock-labs.github.io/support.html
