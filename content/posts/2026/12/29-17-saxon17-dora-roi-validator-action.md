---
title: EU DORA RoI (xBRL-CSV) Compliance Gate
date: 2026-12-29 17:23:39 +00:00
tags:
  - saxon17
  - GitHub Actions
draft: false
repo: https://github.com/saxon17/dora-roi-validator-action
marketplace: https://github.com/marketplace/actions/eu-dora-roi-xbrl-csv-compliance-gate
version: v1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The EU DORA RoI (xBRL-CSV) Compliance Gate GitHub Action validates the 15-table Register of Information packages in a GitHub repository against 61 deterministic EBA DPM 4.0 xBRL-CSV rules using DORA Guard, a stateless tool that performs zero data retention checks. The action ensures that the DORA RoI is compliant with EU regulations by automating the validation process within a CI/CD pipeline.
---


Version updated for **https://github.com/saxon17/dora-roi-validator-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-dora-roi-xbrl-csv-compliance-gate) to find the latest changes.

## Action Summary

The EU DORA RoI (xBRL-CSV) Compliance Gate GitHub Action validates the 15-table Register of Information packages in a GitHub repository against 61 deterministic EBA DPM 4.0 xBRL-CSV rules using DORA Guard, a stateless tool that performs zero data retention checks. The action ensures that the DORA RoI is compliant with EU regulations by automating the validation process within a CI/CD pipeline.

## What's Changed

Initial release of EU DORA RoI (ITS 2024/2956) Compliance Gate.

- Validates all 15 DORA RoI templates (B_01.01–B_99.01) against 61 EBA DPM 4.0 xBRL-CSV rules
- Detects Error 103, 714, 807, 808, ISO 17442 LEI MOD-97-10, and UTF-8 BOM
- Powered by https://dora.secretpiiguard.com (Zero Data Retention)
