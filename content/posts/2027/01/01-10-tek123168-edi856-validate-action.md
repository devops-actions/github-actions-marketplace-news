---
title: EDI 856 ASN Compliance Validator
date: 2027-01-01 10:59:32 +00:00
tags:
  - tek123168
  - GitHub Actions
draft: false
repo: https://github.com/tek123168/edi856-validate-action
marketplace: https://github.com/marketplace/actions/edi-856-asn-compliance-validator
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action validates X12 856 Advance Ship Notice (ASN) files, ensuring compliance with various retailer requirements such as GS1-128 SSCC-18 Mod-10 check digits, GTIN-14 trade item numbers, HL hierarchy structure, and retailer-specific SQEP routing rules. It provides inline PR annotations and a step summary markdown report to help identify and address compliance errors directly within the GitHub workflow.
---


Version updated for **https://github.com/tek123168/edi856-validate-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/edi-856-asn-compliance-validator) to find the latest changes.

## Action Summary

This GitHub Action validates X12 856 Advance Ship Notice (ASN) files, ensuring compliance with various retailer requirements such as GS1-128 SSCC-18 Mod-10 check digits, GTIN-14 trade item numbers, HL hierarchy structure, and retailer-specific SQEP routing rules. It provides inline PR annotations and a step summary markdown report to help identify and address compliance errors directly within the GitHub workflow.

## What's Changed

Initial release of the zero-dependency Node 20 GitHub Action for validating X12 856 Advance Ship Notices, GS1-128 SSCC-18 Mod-10 check digits, GTIN-14 trade item numbers, and Walmart SQEP / KeHE / UNFI rules directly in CI.
