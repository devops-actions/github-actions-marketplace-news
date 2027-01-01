---
title: Billhorse E-Invoice Validator
date: 2027-01-01 18:51:38 +00:00
tags:
  - Billhorse
  - GitHub Actions
draft: false
repo: https://github.com/Billhorse/validate-e-invoices
marketplace: https://github.com/marketplace/actions/billhorse-e-invoice-validator
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  A GitHub Action that checks e-invoices against predefined rules and formats using the Billhorse API. It automates validation in every push and pull request, providing detailed error reports with links to explanations of each rule. The action is free and handles multiple file formats, including XRechnung, ZUGFeRD/Factur-X, Peppol BIS Billing 3.0, EN 16931 UBL/CII, NLCIUS, FatturaPA (Italy), FA(3) for KSeF (Poland), and Facturae (Spain).
---


Version updated for **https://github.com/Billhorse/validate-e-invoices** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/billhorse-e-invoice-validator) to find the latest changes.

## Action Summary

A GitHub Action that checks e-invoices against predefined rules and formats using the Billhorse API. It automates validation in every push and pull request, providing detailed error reports with links to explanations of each rule. The action is free and handles multiple file formats, including XRechnung, ZUGFeRD/Factur-X, Peppol BIS Billing 3.0, EN 16931 UBL/CII, NLCIUS, FatturaPA (Italy), FA(3) for KSeF (Poland), and Facturae (Spain).

## What's Changed

First release of the Billhorse E-Invoice Validator.

Checks the e-invoices your software creates on every push or pull request and fails the build if one is invalid.

- **Formats:** XRechnung, ZUGFeRD, Factur-X, Peppol BIS, FatturaPA, KSeF FA(3), Facturae and other EN 16931 invoices (UBL, CII)
- **Clear errors:** every finding names the violated rule and links to a plain-language explanation
- **Free:** validation does not count towards your Billhorse quota

You need a free API key from https://console.billhorse.com. See the README for setup.
