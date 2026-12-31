---
title: EU Website Compliance Gate (WCAG 2.2 / EAA / BFSG + GDPR + Ed25519 Proofs)
date: 2026-12-31 01:30:32 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/eu-compliance-action
marketplace: https://github.com/marketplace/actions/eu-website-compliance-gate-wcag-2-2-eaa-bfsg-gdpr-ed25519-proofs
version: v2.0.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates compliance checks for European software and web development projects. It verifies adherence to EU regulations such as GDPR, NIS2, AI Act, WCAG standards, and XRechnung 3.0.2. The action provides real-time compliance comments, live badge updates, and cryptographically verified artifacts through Ed25519 proofs. It performs zero-dependency checks on CycloneDX, SPDX, and 10 lockfile formats locally, ensuring no source code uploads.
---


Version updated for **https://github.com/Liebreich-Software/eu-compliance-action** to version **v2.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-website-compliance-gate-wcag-2-2-eaa-bfsg-gdpr-ed25519-proofs) to find the latest changes.

## Action Summary

This GitHub Action automates compliance checks for European software and web development projects. It verifies adherence to EU regulations such as GDPR, NIS2, AI Act, WCAG standards, and XRechnung 3.0.2. The action provides real-time compliance comments, live badge updates, and cryptographically verified artifacts through Ed25519 proofs. It performs zero-dependency checks on CycloneDX, SPDX, and 10 lockfile formats locally, ensuring no source code uploads.

## What's Changed

Fixes case-sensitive OSV `/v1/vulns/<id>` advisory lookup in `cra_scanner.py:832` (preserving lowercase GHSA IDs so `log4j-core 2.14.1` resolves `GHSA-jfh8-c2jp-5v3q` -> `CVE-2021-44228`). Verified live against `api.osv.dev` and covered by regression unit test.
