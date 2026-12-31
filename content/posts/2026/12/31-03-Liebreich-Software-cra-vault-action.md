---
title: CRA-Vault EU CRA & AI Act Gate
date: 2026-12-31 03:08:08 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/cra-vault-action
marketplace: https://github.com/marketplace/actions/cra-vault-eu-cra-ai-act-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates compliance checks for EU Cyber Resilience Act (CRA) and AI Act requirements. It ensures that every repository complies with retention gaps, CVEs, ENISA EUVD maps, deadlines, AI disclosures, and offline manifest verification. The action runs locally or via CI pipelines and outputs SARIF reports for easy integration into GitHub's security tools.
---


Version updated for **https://github.com/Liebreich-Software/cra-vault-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cra-vault-eu-cra-ai-act-gate) to find the latest changes.

## Action Summary

This GitHub Action automates compliance checks for EU Cyber Resilience Act (CRA) and AI Act requirements. It ensures that every repository complies with retention gaps, CVEs, ENISA EUVD maps, deadlines, AI disclosures, and offline manifest verification. The action runs locally or via CI pipelines and outputs SARIF reports for easy integration into GitHub's security tools.

## What's Changed

Zero-dependency, zero-egress GitHub Action (`uses: Liebreich-Software/cra-vault-action@v1`) and local CLI for EU CRA 90d-vs-3,652d Annex VII retention gap checks, 7-lockfile + CycloneDX/SPDX offline CISA KEV (1,874 CVEs) & ENISA EUVD (585 cross-maps) scanning, EU AI Act Art. 50 checks, SARIF 2.1.0, and offline Ed25519 manifest verification.
