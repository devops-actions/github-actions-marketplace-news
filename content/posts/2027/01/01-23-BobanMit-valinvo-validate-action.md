---
title: "Valinvo e-invoice validator (XRechnung, ZUGFeRD, Peppol)"
date: 2027-01-01 23:59:55 +00:00
tags:
  - "BobanMit"
  - GitHub Actions
draft: false
repo: "https://github.com/BobanMit/valinvo-validate-action"
marketplace: "https://github.com/marketplace/actions/valinvo-e-invoice-validator-xrechnung-zugferd-peppol"
version: "v1.2.6"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "A GitHub Action that checks various e-invoice formats (XRechnung, ZUGFeRD/Factur-X, Peppol BIS Billing 3.0) against official rules and XML schemas using Valinvo's validation service. It supports PDFs containing embedded invoices and provides detailed error messages with rule IDs and XPath locations. The action checks for compliance with national rules and allows configuring terms of use or API keys for authentication."
---


Version updated for **https://github.com/BobanMit/valinvo-validate-action** to version **v1.2.6**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/valinvo-e-invoice-validator-xrechnung-zugferd-peppol) to find the latest changes.

## Action Summary

A GitHub Action that checks various e-invoice formats (XRechnung, ZUGFeRD/Factur-X, Peppol BIS Billing 3.0) against official rules and XML schemas using Valinvo's validation service. It supports PDFs containing embedded invoices and provides detailed error messages with rule IDs and XPath locations. The action checks for compliance with national rules and allows configuring terms of use or API keys for authentication.

## What's Changed

The report output now mentions the signed proof. README updated for proofs signed with ML-DSA-65.
