---
title: EU Battery Passport 2027 (Annex XIII) CI Gate
date: 2026-12-31 02:15:52 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/eu-battery-passport-ci-action
marketplace: https://github.com/marketplace/actions/eu-battery-passport-2027-annex-xiii-ci-gate
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the validation of EU Battery Passport Annex XIII battery manifest files in CI pipelines using Zero-Egress Node.js 20. It checks GS1 GTIN-14 Mod-10 check digits, GS1 Digital Link URIs, electrical physics, Carbon Footprint, recycled-content minimums, EORI & non-EU Authorized Rep, SHA-256 digests, and OWASP CWE-1236 safe CSV. The action ensures zero runtime dependencies and network egress, with an interactive browser-based Battery Passport generator available. It provides a CLI for local validation without network dependencies or installations.
---


Version updated for **https://github.com/Liebreich-Software/eu-battery-passport-ci-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-battery-passport-2027-annex-xiii-ci-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the validation of EU Battery Passport Annex XIII battery manifest files in CI pipelines using Zero-Egress Node.js 20. It checks GS1 GTIN-14 Mod-10 check digits, GS1 Digital Link URIs, electrical physics, Carbon Footprint, recycled-content minimums, EORI & non-EU Authorized Rep, SHA-256 digests, and OWASP CWE-1236 safe CSV. The action ensures zero runtime dependencies and network egress, with an interactive browser-based Battery Passport generator available. It provides a CLI for local validation without network dependencies or installations.

## What's Changed

Metadata-only release cut from `main` (`f143ca78723d`) for GitHub Marketplace publishing (`action.yml` `description` shortened to `106` chars, within the 125-char limit).

### Changes since `v1.0.0`
- chore(license): use full standard Apache-2.0 text for native GitHub SPDX detection
- chore(action): shorten description to 106 chars (<=125 Marketplace limit) [skip ci]

No runtime or API changes vs. `v1.0.0` (immutable `v1.0.0` tag untouched).
