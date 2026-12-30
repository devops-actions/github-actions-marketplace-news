---
title: InvoLayer e-invoice validator
date: 2026-12-30 00:10:03 +00:00
tags:
  - orhib
  - GitHub Actions
draft: false
repo: https://github.com/orhib/involayer-action
marketplace: https://github.com/marketplace/actions/involayer-e-invoice-validator
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action validates e-invoices in your CI pipeline or from the command line using the InvoLayer API. It checks for errors and warnings, providing official rule IDs, explanations, and links to rules, with the job summary showing a table of results. The tool supports various invoice formats and can fail on warnings if specified.
---


Version updated for **https://github.com/orhib/involayer-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/involayer-e-invoice-validator) to find the latest changes.

## Action Summary

This GitHub Action validates e-invoices in your CI pipeline or from the command line using the InvoLayer API. It checks for errors and warnings, providing official rule IDs, explanations, and links to rules, with the job summary showing a table of results. The tool supports various invoice formats and can fail on warnings if specified.

## What's Changed

The action is now InvoLayer (the product was renamed; the site is https://involayer.com).

- It calls https://api.involayer.com. Version 1.0.0 called the old address, which no longer answers, so update to this version: `uses: orhib/involayer-action@v1`.
- The script is `involayer.py`; its environment variables are `INVOLAYER_API_KEY` and `INVOLAYER_API_URL`.
- The inputs of the action are unchanged.
