---
title: Validate E-Invoice (EN 16931)
date: 2026-12-30 10:23:11 +00:00
tags:
  - attestwire
  - GitHub Actions
draft: false
repo: https://github.com/attestwire/validate-einvoice-action
marketplace: https://github.com/marketplace/actions/validate-e-invoice-en-16931
version: v1.21.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action checks XML and PDF files containing invoices against the EN 16931 standard, providing feedback to identify errors and suggest fixes before changes are made to billing software. It supports UBL and CII formats, including XRechnung, Peppol BIS Billing 3.0, Factur-X, and ZUGFeRD PDFs.
---


Version updated for **https://github.com/attestwire/validate-einvoice-action** to version **v1.21.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/validate-e-invoice-en-16931) to find the latest changes.

## Action Summary

This GitHub Action checks XML and PDF files containing invoices against the EN 16931 standard, providing feedback to identify errors and suggest fixes before changes are made to billing software. It supports UBL and CII formats, including XRechnung, Peppol BIS Billing 3.0, Factur-X, and ZUGFeRD PDFs.

## What's Changed

Check Dutch buyer details, payment information and missing invoice totals before a customer receives the file. Local checks use Attestwire 1.27.0 on your runner.

Some invoices that passed before may now fail. Set `uses: attestwire/validate-einvoice-action@v1.21.0` and run your usual samples. Check the document count and review any new findings before changing your workflow. If you already use `@v1`, the updated checks apply automatically.

[Review the test results and limits](https://attestwire.com/accuracy)
