---
title: NIS2 / § 32 BSIG Incident Drill & 24h/72h/1M Gate
date: 2026-12-31 02:21:16 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/nis2-bsig32-drill-action
marketplace: https://github.com/marketplace/actions/nis2-32-bsig-incident-drill-24h-72h-1m-gate
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the execution of a tabletop incident drill for the German § 32 BSIG regulation and the EU NIS2 Art. 23 directive within CI pipelines. It generates accurate clocks for statutory warnings, notifications, and final reports in Germany (MEZ/MESZ) with UTC time zone adjustments, including leap years and month-end clamping. The action outputs the incident details in BSI-Portal JSON format, a safe CSV file with OWASP CWE-1236, and a local SHA-256 evidence digest. It also provides a zero-egress Node.js 20 runtime setup and requires no external dependencies.
---


Version updated for **https://github.com/Liebreich-Software/nis2-bsig32-drill-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nis2-32-bsig-incident-drill-24h-72h-1m-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of a tabletop incident drill for the German § 32 BSIG regulation and the EU NIS2 Art. 23 directive within CI pipelines. It generates accurate clocks for statutory warnings, notifications, and final reports in Germany (MEZ/MESZ) with UTC time zone adjustments, including leap years and month-end clamping. The action outputs the incident details in BSI-Portal JSON format, a safe CSV file with OWASP CWE-1236, and a local SHA-256 evidence digest. It also provides a zero-egress Node.js 20 runtime setup and requires no external dependencies.

## What's Changed

Metadata-only release cut from `main` (`bfc3e26b9455`) for GitHub Marketplace publishing (`action.yml` `description` shortened to `106` chars, within the 125-char limit).

### Changes since `v1.0.0`
- chore(license): use full standard Apache-2.0 text for native GitHub SPDX detection
- chore(action): shorten description to 106 chars (<=125 Marketplace limit) [skip ci]

No runtime or API changes vs. `v1.0.0` (immutable `v1.0.0` tag untouched).
