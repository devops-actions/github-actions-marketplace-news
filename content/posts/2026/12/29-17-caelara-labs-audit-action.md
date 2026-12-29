---
title: OEN Domain Audit
date: 2026-12-29 17:32:14 +00:00
tags:
  - caelara-labs
  - GitHub Actions
draft: false
repo: https://github.com/caelara-labs/audit-action
marketplace: https://github.com/marketplace/actions/oen-domain-audit
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action audits the AI readiness and trust of a public domain using OEN to gather data on llms.txt, AI crawler access, SPF, DMARC, certificates, and security headers. It checks if the scores are above a specified minimum threshold and stops a release if they drop. The action is free for up to three live calls and then costs $1 per call thereafter, with keys required for paid calls.
---


Version updated for **https://github.com/caelara-labs/audit-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oen-domain-audit) to find the latest changes.

## Action Summary

The GitHub Action audits the AI readiness and trust of a public domain using OEN to gather data on llms.txt, AI crawler access, SPF, DMARC, certificates, and security headers. It checks if the scores are above a specified minimum threshold and stops a release if they drop. The action is free for up to three live calls and then costs $1 per call thereafter, with keys required for paid calls.

## What's Changed

Initial GitHub Marketplace release of `caelara-labs/audit-action`.

### What It Checks
- **AI Search Readiness:** Verifies `/llms.txt` availability and AI crawler access in `robots.txt`.
- **Email & Transport Security:** Validates SPF, DMARC, HTTPS/TLS certificate status, and core security headers.
- **Verifiable Proof:** Returns an `ai-readiness-score`, `trust-score`, and recomputable SHA-256 `receipt-hash` in CI/CD outputs.

### Pricing & Privacy
- **Zero signup to start:** First 3 live calls are free (`$0`), with `0 bytes` of request text retained.
- **Pay-as-you-go:** Prepaid credits from `$1` (`5,000 EGU`, credits never expire, zero subscriptions) or per-call `x402` USDC on Base (`$0.005–$0.050/call`).

