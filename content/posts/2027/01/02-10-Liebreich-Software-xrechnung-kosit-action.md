---
title: "Liebreich XRechnung / ZUGFeRD / Peppol KoSIT CI Gate"
date: 2027-01-02 10:28:57 +00:00
tags:
  - "Liebreich-Software"
  - GitHub Actions
draft: false
repo: "https://github.com/Liebreich-Software/xrechnung-kosit-action"
marketplace: "https://github.com/marketplace/actions/liebreich-xrechnung-zugferd-peppol-kosit-ci-gate"
version: "v1.1.2"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "20"
actionSummary: "The Liebreich XRechnung / ZUGFeRD / Peppol KoSIT CI Gate GitHub Action is a zero-dependency action that runs the real KoSIT Validator v1.6.3 directly inside your CI runner, with SHA-256 pinning, single-JVM batching, and 0 invoice bytes uploaded. It supports three validation modes: `kosit` (default), `kosit-http`, and `quick-offline`. The action verifies invoices using KoSIT Schematron, providing SARIF 2.1.0 reports and sticky PR comments for authoritative PR/CI validation."
---


Version updated for **https://github.com/Liebreich-Software/xrechnung-kosit-action** to version **v1.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/liebreich-xrechnung-zugferd-peppol-kosit-ci-gate) to find the latest changes.

## Action Summary

The Liebreich XRechnung / ZUGFeRD / Peppol KoSIT CI Gate GitHub Action is a zero-dependency action that runs the real KoSIT Validator v1.6.3 directly inside your CI runner, with SHA-256 pinning, single-JVM batching, and 0 invoice bytes uploaded. It supports three validation modes: `kosit` (default), `kosit-http`, and `quick-offline`. The action verifies invoices using KoSIT Schematron, providing SARIF 2.1.0 reports and sticky PR comments for authoritative PR/CI validation.

## What's Changed

CI passed incl. real KoSIT v1.6.3 E2E + RED-tests (run 53246534271). Updated PR comment with XPTY0004_SILENT_CRASH_GUARD, Batch-25 GoBD ZIP, and Ed25519 Quote PDF (?product_id=selfhost-company-490). Floating v1 tag updated.
