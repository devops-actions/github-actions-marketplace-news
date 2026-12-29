---
title: VeriMailX Email Verification
date: 2026-12-29 08:27:43 +00:00
tags:
  - verimailx-official
  - GitHub Actions
draft: false
repo: https://github.com/verimailx-official/verify-emails-action
marketplace: https://github.com/marketplace/actions/verimailx-email-verification
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The VeriMailX Email Verification GitHub Action verifies a list of email addresses using the bulk endpoint and writes the results to a CSV file, allowing you to handle invalid or risky emails differently. It supports both newline-separated strings and files containing email addresses, masks the API key for security, and provides job summaries in the GitHub Actions UI. The action can fail the build if any addresses are marked as `invalid` or `risky`.
---


Version updated for **https://github.com/verimailx-official/verify-emails-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/verimailx-email-verification) to find the latest changes.

## Action Summary

The VeriMailX Email Verification GitHub Action verifies a list of email addresses using the bulk endpoint and writes the results to a CSV file, allowing you to handle invalid or risky emails differently. It supports both newline-separated strings and files containing email addresses, masks the API key for security, and provides job summaries in the GitHub Actions UI. The action can fail the build if any addresses are marked as `invalid` or `risky`.

## What's Changed

## Initial release

Verify email addresses in GitHub Actions workflows using your own VeriMailX API key stored as a GitHub secret. Supports newline-separated addresses or CSV/TXT input, CSV results, job summaries and configurable failure thresholds.

- Node.js 24 runtime and bundled distribution
- 62 automated tests passed; dependency audit reported zero vulnerabilities
- Credentials masked and transmitted only with the intended authenticated requests

See the README for usage, limitations and credit costs. Live API testing was not performed as part of these automated checks.
