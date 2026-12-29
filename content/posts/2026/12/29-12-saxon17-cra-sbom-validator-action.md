---
title: EU CRA & BSI TR-03183-2 SBOM Compliance Gate
date: 2026-12-29 12:10:31 +00:00
tags:
  - saxon17
  - GitHub Actions
draft: false
repo: https://github.com/saxon17/cra-sbom-validator-action
marketplace: https://github.com/marketplace/actions/eu-cra-bsi-tr-03183-2-sbom-compliance-gate
version: v1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action checks if CycloneDX or SPDX SBOMs meet EU Cyber Resilience Act (CRA) and German BSI TR-03183-2 compliance requirements. It automatically blocks non-compliant pull requests, providing a markdown audit table in the step summary. The action supports validation against specific criteria, including SHA-512 hashes, metadata, dependencies graph, PURLs, and VEX justifications.
---


Version updated for **https://github.com/saxon17/cra-sbom-validator-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-cra-bsi-tr-03183-2-sbom-compliance-gate) to find the latest changes.

## Action Summary

This GitHub Action checks if CycloneDX or SPDX SBOMs meet EU Cyber Resilience Act (CRA) and German BSI TR-03183-2 compliance requirements. It automatically blocks non-compliant pull requests, providing a markdown audit table in the step summary. The action supports validation against specific criteria, including SHA-512 hashes, metadata, dependencies graph, PURLs, and VEX justifications.

## What's Changed

Initial release of EU CRA & BSI TR-03183-2 SBOM Compliance Gate.

- Validates CycloneDX 1.5/1.6 and SPDX 2.3/3.0 SBOMs against 64 deterministic BSI TR-03183-2 & EU CRA rules
- Prints a Markdown compliance summary table in GitHub Actions Step Summary
- Powered by https://cra.secretpiiguard.com (stateless, zero data retention)
