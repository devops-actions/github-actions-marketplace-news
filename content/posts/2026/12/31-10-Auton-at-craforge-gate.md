---
title: CRAForge EU CRA Compliance Gate
date: 2026-12-31 10:09:12 +00:00
tags:
  - Auton-at
  - GitHub Actions
draft: false
repo: https://github.com/Auton-at/craforge-gate
marketplace: https://github.com/marketplace/actions/craforge-eu-cra-compliance-gate
version: v1.0.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `Auton-at/craforge-gate` is a thin, zero-dependency CLI and CI/CD tool that automates EU Cyber Resilience Act (Regulation (EU) 2024/2847) and BSI TR-03183-2 v2.1.0 compliance checks for projects using various dependency formats such as lockfiles, CycloneDX, and SPDX. Key features include SBOM validation, active-exploit gating, SARIF output, format conversion, CRA classification, and BSI Audit PDF generation. This action can be easily integrated into GitHub workflows to ensure compliance with EU data protection laws and security standards in CI/CD pipelines without requiring API keys or additional setup.
---


Version updated for **https://github.com/Auton-at/craforge-gate** to version **v1.0.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/craforge-eu-cra-compliance-gate) to find the latest changes.

## Action Summary

The GitHub Action `Auton-at/craforge-gate` is a thin, zero-dependency CLI and CI/CD tool that automates EU Cyber Resilience Act (Regulation (EU) 2024/2847) and BSI TR-03183-2 v2.1.0 compliance checks for projects using various dependency formats such as lockfiles, CycloneDX, and SPDX. Key features include SBOM validation, active-exploit gating, SARIF output, format conversion, CRA classification, and BSI Audit PDF generation. This action can be easily integrated into GitHub workflows to ensure compliance with EU data protection laws and security standards in CI/CD pipelines without requiring API keys or additional setup.

## What's Changed

Text only: results, exit codes, options, JSON fields and SARIF rule ids and tags are the same as in v1.0.1.

## Corrected

- **24-hour deadline (CRA Article 14):** Earlier versions called a hit on CISA KEV or ENISA EUVD a "24h early-warning trigger". That was wrong. A hit is a reason to check at once. The deadline starts when you become aware that the flaw has been exploited in your own product ([Regulation (EU) 2024/2847](https://eur-lex.europa.eu/eli/reg/2024/2847/oj), Art. 14(1) and (2); Commission guidance C/2026/6013, points 213 and 218).
- **Conversion:** no longer called "lossless". SPDX 2.3 cannot hold all fields of CycloneDX 1.6, so keep the original file.
- **`classify`:** if the class is unclear or the product is outside the scope, the text output no longer says "self-assessment permitted". It now also shows the explanation that comes with every answer.
- **PASS** now says what it covers: the limits you set. It is not proof of CRA conformity.
- **README:** a free account saves 1 product and checks it at upload, without automatic re-checks. CI/CD keys need the Pro or Consultancy Partner plan.

`Auton-at/craforge-gate@v1` now points to this version. If your build reads the text output instead of `--json`, see the [changed lines](https://github.com/Auton-at/craforge-gate/compare/v1.0.1...v1.0.2).

