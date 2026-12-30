---
title: EU Website Compliance Gate (WCAG 2.2 / EAA / BFSG + GDPR + Ed25519 Proofs)
date: 2026-12-30 00:49:24 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/eu-compliance-action
marketplace: https://github.com/marketplace/actions/eu-website-compliance-gate-wcag-2-2-eaa-bfsg-gdpr-ed25519-proofs
version: v2.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the enforcement of European compliance guidelines such as GDPR, WCAG 2.2 AA, and EU AI Act requirements on every pull request in a repository. It evaluates technical documentation (CycloneDX SBOMs), source code components, and configuration files to ensure they meet the specified standards, providing real-time feedback and badges.
---


Version updated for **https://github.com/Liebreich-Software/eu-compliance-action** to version **v2.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-website-compliance-gate-wcag-2-2-eaa-bfsg-gdpr-ed25519-proofs) to find the latest changes.

## Action Summary

This GitHub Action automates the enforcement of European compliance guidelines such as GDPR, WCAG 2.2 AA, and EU AI Act requirements on every pull request in a repository. It evaluates technical documentation (CycloneDX SBOMs), source code components, and configuration files to ensure they meet the specified standards, providing real-time feedback and badges.

## What's Changed

Zero breaking changes over v2.0.1.

### What changed in v2.0.2
- **EU CRA 90-Day vs. 10-Year Retention Gap Warning:** When `checks` includes `cra`, `run_gate.py` now prints a concise `::notice::` and summary/PR callout highlighting GitHub Actions' 90-day CI artifact purge (max 400d Enterprise) vs. EU CRA Art. 13(10) / Annex VII 10-year (3,652-day) technical-file retention, linking directly to the free zero-egress SBOM & 90-day expiry grader (`1,874` CISA KEV / `585` ENISA EUVD CVEs), free MIT RFC 3161 release-bundle Action (`Liebreich-dev/cra-ce-evidence-action`), and managed 10-year WORM Vault (`€149/mo` Founding, final price § 19 UStG).
- **README sync:** Documented the 90-day vs. 10-year gap and live public GitHub `owner/repo` grader in the EU CRA section; updated stale remote MCP tool count (`14` -> `15`).
- **Tests:** Added `test_08_cra_emits_90day_vs_10year_retention_warning_only_for_cra` verifying warning emission in `cra` runs and isolation in non-`cra` runs (`15/15` PASS).

Moving tag `v2` now points to `v2.0.2`.
