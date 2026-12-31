---
title: Validate E-Invoice (EN 16931)
date: 2026-12-31 09:46:51 +00:00
tags:
  - attestwire
  - GitHub Actions
draft: false
repo: https://github.com/attestwire/validate-einvoice-action
marketplace: https://github.com/marketplace/actions/validate-e-invoice-en-16931
version: v1.22.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action checks E-Invoices in XML and PDF format on pull requests to ensure they meet the EN 16931 standard. It identifies errors in files and suggests fixes, helping developers avoid costly changes before deploying to production. The action runs on GitHub runners without requiring a key or Attestwire fee, using fictional invoices for logs and summaries.
---


Version updated for **https://github.com/attestwire/validate-einvoice-action** to version **v1.22.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/validate-e-invoice-en-16931) to find the latest changes.

## Action Summary

This GitHub Action checks E-Invoices in XML and PDF format on pull requests to ensure they meet the EN 16931 standard. It identifies errors in files and suggests fixes, helping developers avoid costly changes before deploying to production. The action runs on GitHub runners without requiring a key or Attestwire fee, using fictional invoices for logs and summaries.

## What's Changed

Review possible duplicate freight charges, negative prepayments and unusually large rounding adjustments before you send an invoice. These warnings flag amounts worth checking. They do not prove a billing error.

This release bundles @attestwire/en16931 1.28.0 for offline checks. It improves decimal accuracy and includes earlier security fixes. Some invoices that passed before may now fail. Run your usual sample invoices and review any new findings, especially if warnings block your build.
