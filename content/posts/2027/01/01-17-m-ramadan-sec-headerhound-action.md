---
title: HeaderHound Snapshot Audit
date: 2027-01-01 17:24:34 +00:00
tags:
  - m-ramadan-sec
  - GitHub Actions
draft: false
repo: https://github.com/m-ramadan-sec/headerhound-action
marketplace: https://github.com/marketplace/actions/headerhound-snapshot-audit
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The HeaderHound Snapshot Audit action checks a saved HTTP response against HeaderHound rules and enforces a minimum score offline. It ensures that browser security controls remain consistent before deployment by comparing them to a baseline or sanitized JSON report from HeaderHound 0.5.0. The action supports retesting CORS policies offline, reviewing duplicate HSTS directives, and exporting SARIF rules for review.
---


Version updated for **https://github.com/m-ramadan-sec/headerhound-action** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/headerhound-snapshot-audit) to find the latest changes.

## Action Summary

The HeaderHound Snapshot Audit action checks a saved HTTP response against HeaderHound rules and enforces a minimum score offline. It ensures that browser security controls remain consistent before deployment by comparing them to a baseline or sanitized JSON report from HeaderHound 0.5.0. The action supports retesting CORS policies offline, reviewing duplicate HSTS directives, and exporting SARIF rules for review.

## What's Changed

Use saved HeaderHound 0.5.0 reports and response baselines in CI without contacting the recorded hosts.

- Review recorded TLS, redirect and CORS preflight evidence. Duplicate HSTS directives, Referrer-Policy fallback lists and cookie domain scope can change existing scores.
- Reject incomplete batches in either input so a missing route cannot silently pass.
- Include CWE, OWASP and confidence labels in SARIF rules. Cross-host redirect messages omit hostnames.

Existing workflow inputs and outputs are unchanged. Keep snapshots sanitized. The limit remains 32 responses and 1 MiB per report or baseline.

