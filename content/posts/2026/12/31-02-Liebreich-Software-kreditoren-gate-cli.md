---
title: Kreditoren-Gate — Incoming E-Rechnung & IBAN Fraud Firewall
date: 2026-12-31 02:34:52 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/kreditoren-gate-cli
marketplace: https://github.com/marketplace/actions/kreditoren-gate-incoming-e-rechnung-iban-fraud-firewall
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub action automates the validation and verification of incoming electronic invoices (EN 16931) using the Kreditoren-Gate CLI. It checks for compliance with schema requirements, validates EN 16931 math, performs ISO 13616 Mod-97 IBAN validation, and blocks silent vendor IBAN swaps. The action runs locally with zero runtime dependencies and network calls, ensuring a secure and reliable audit process for CI/CD pipelines and accounting automation tasks.
---


Version updated for **https://github.com/Liebreich-Software/kreditoren-gate-cli** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kreditoren-gate-incoming-e-rechnung-iban-fraud-firewall) to find the latest changes.

## Action Summary

This GitHub action automates the validation and verification of incoming electronic invoices (EN 16931) using the Kreditoren-Gate CLI. It checks for compliance with schema requirements, validates EN 16931 math, performs ISO 13616 Mod-97 IBAN validation, and blocks silent vendor IBAN swaps. The action runs locally with zero runtime dependencies and network calls, ensuring a secure and reliable audit process for CI/CD pipelines and accounting automation tasks.

## What's Changed

Metadata-only release cut from `main` (`c1dce8353ecb`) for GitHub Marketplace publishing (`action.yml` `description` shortened to `105` chars, within the 125-char limit).

### Changes since `v1.0.0`
- docs(readme): sync live JetBrains/Starter counts and canonical URLs [skip ci]
- chore(action): shorten description to 105 chars (<=125 Marketplace limit) [skip ci]

No runtime or API changes vs. `v1.0.0` (immutable `v1.0.0` tag untouched).
