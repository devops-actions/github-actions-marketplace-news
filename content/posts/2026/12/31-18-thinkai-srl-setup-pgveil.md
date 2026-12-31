---
title: Setup pgveil CLI & PR Schema Drift Gate
date: 2026-12-31 18:14:09 +00:00
tags:
  - thinkai-srl
  - GitHub Actions
draft: false
repo: https://github.com/thinkai-srl/setup-pgveil
marketplace: https://github.com/marketplace/actions/setup-pgveil-cli-pr-schema-drift-gate
version: v1.0.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the installation of the static **pgveil CLI** on various operating systems, ensuring secure and validated installations with SHA256SUMS verification. It also provides options to enforce StrictPIIGuard Pull Request schema drift gates using SARIF output and supports offline verification of OpenPGP signatures and Ed25519 audit receipts.
---


Version updated for **https://github.com/thinkai-srl/setup-pgveil** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-pgveil-cli-pr-schema-drift-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the installation of the static **pgveil CLI** on various operating systems, ensuring secure and validated installations with SHA256SUMS verification. It also provides options to enforce StrictPIIGuard Pull Request schema drift gates using SARIF output and supports offline verification of OpenPGP signatures and Ed25519 audit receipts.

## What's Changed

Installs pgveil CLI **v1.8.4** by default. Earlier versions of this action installed v1.8.0, which lacks the latest security fixes.

**If you do not pin `version`:** your workflow moves to v1.8.4 automatically with `setup-pgveil@v1`. The schema gate now detects more personal data columns, such as `EmailAddress` or `email1`, and can stop with exit code 10. Add those columns to `masking.yaml`. To stay on the old version for now, set `version: "v1.8.0"`.

Release notes for the CLI: https://pgveil.com/en/changelog

