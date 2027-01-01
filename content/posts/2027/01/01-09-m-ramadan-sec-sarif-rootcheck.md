---
title: SARIF Rootcheck
date: 2027-01-01 09:53:11 +00:00
tags:
  - m-ramadan-sec
  - GitHub Actions
draft: false
repo: https://github.com/m-ramadan-sec/sarif-rootcheck
marketplace: https://github.com/marketplace/actions/sarif-rootcheck
version: v0.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The SARIF Rootcheck GitHub Action checks whether SARIF findings point to files in the commit that are supposed to be uploaded against them. It helps identify and resolve ambiguous paths by comparing paths found in the SARIF report with a specified directory or file list. The action can also generate a verified copy of the SARIF report after reviewing the scan directory, ensuring all paths are correctly referenced.
---


Version updated for **https://github.com/m-ramadan-sec/sarif-rootcheck** to version **v0.3.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sarif-rootcheck) to find the latest changes.

## Action Summary

The SARIF Rootcheck GitHub Action checks whether SARIF findings point to files in the commit that are supposed to be uploaded against them. It helps identify and resolve ambiguous paths by comparing paths found in the SARIF report with a specified directory or file list. The action can also generate a verified copy of the SARIF report after reviewing the scan directory, ensuring all paths are correctly referenced.

## What's Changed

Run `sarif-rootcheck report.sarif` inside a trusted checkout to read the nearest committed Git tree. Explicit manifests, `--git` and `--rev` remain available.

The Action and CLI suggest source settings for Semgrep, Trivy and CodeQL when paths do not match. Suggestions are advisory and never execute report text. The optional correction step still requires a reviewed prefix.

[Six reproducible cases](https://github.com/m-ramadan-sec/sarif-rootcheck/blob/v0.3.0/docs/scanner-cases.md) compare nested and checkout-root reports generated with real scanners and two synthetic source files. No code scanning upload was required.

