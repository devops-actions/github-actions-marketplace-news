---
title: BillingGuard Webhook Security Gate
date: 2026-12-31 09:20:25 +00:00
tags:
  - IberiaTools
  - GitHub Actions
draft: false
repo: https://github.com/IberiaTools/billingguard
marketplace: https://github.com/marketplace/actions/billingguard-webhook-security-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The BillingGuard action is a static code auditing tool that helps identify and prevent security issues in webhook payloads from popular payment gateways like Stripe, Polar.sh, Paddle, and Lemon Squeezy. It checks for common vulnerabilities such as missing cryptographic signatures, improper use of time-safe comparisons, duplicate event handling, and hard-coded billing keys. The action supports various platforms including VS Code, CLI, GitHub Actions, and MCP, providing a comprehensive security audit before deployment.
---


Version updated for **https://github.com/IberiaTools/billingguard** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/billingguard-webhook-security-gate) to find the latest changes.

## Action Summary

The BillingGuard action is a static code auditing tool that helps identify and prevent security issues in webhook payloads from popular payment gateways like Stripe, Polar.sh, Paddle, and Lemon Squeezy. It checks for common vulnerabilities such as missing cryptographic signatures, improper use of time-safe comparisons, duplicate event handling, and hard-coded billing keys. The action supports various platforms including VS Code, CLI, GitHub Actions, and MCP, providing a comprehensive security audit before deployment.

## What's Changed

Static CI & PR check catching broken raw-body parsers, missing HMAC verification, non-constant-time comparisons, missing idempotency, missing refund/dispute revocations, out-of-order overwrites, and leaked billing keys across Stripe, Polar.sh, Paddle, and Lemon Squeezy (BG001–BG008) with SARIF 2.1.0 output.

- **Pro Solo ($29/mo):** https://buy.polar.sh/polar_cl_EmKJHXV1kGZrzxIKXn6yAIgqPal32HyrRD1tx1jm6rM
- **Team ($79/mo, 10 activations):** https://buy.polar.sh/polar_cl_iJZm18xN4NScodRUBhy4KXbXtHSabxBNvQVAF0kGlp0
- **Guide:** https://iberiatools-hub.iberiatools.workers.dev/billingguard-webhook-audit
