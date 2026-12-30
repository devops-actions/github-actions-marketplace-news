---
title: Valinvo e-invoice validator (XRechnung, ZUGFeRD, Peppol)
date: 2026-12-30 18:27:08 +00:00
tags:
  - BobanMit
  - GitHub Actions
draft: false
repo: https://github.com/BobanMit/valinvo-validate-action
marketplace: https://github.com/marketplace/actions/valinvo-e-invoice-validator-xrechnung-zugferd-peppol
version: v1.2.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks e-invoices in your CI pipeline, including XRechnung, ZUGFeRD/Factur-X, and Peppol BIS Billing 3.0 formats against official rules (XML schema and Schematron). It provides annotations directly on PDF files with rule IDs and XPath information and supports using either an API key or accepting terms to access the service.
---


Version updated for **https://github.com/BobanMit/valinvo-validate-action** to version **v1.2.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/valinvo-e-invoice-validator-xrechnung-zugferd-peppol) to find the latest changes.

## Action Summary

This GitHub Action checks e-invoices in your CI pipeline, including XRechnung, ZUGFeRD/Factur-X, and Peppol BIS Billing 3.0 formats against official rules (XML schema and Schematron). It provides annotations directly on PDF files with rule IDs and XPath information and supports using either an API key or accepting terms to access the service.

## What's Changed

README: the signed proof uses Ed25519 and ML-DSA-65 (post-quantum). No change to how the Action works.
