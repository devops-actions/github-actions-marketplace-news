---
title: Torvon/Scan
date: 2026-12-11 07:01:12 +00:00
tags:
  - TorvonHQ
  - GitHub Actions
draft: false
repo: https://github.com/TorvonHQ/scan-action
marketplace: https://github.com/marketplace/actions/torvon-scan
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Torvon/Scan Action is a GitHub Actions tool that scans source code for cryptography use. It uses the Torvon CLI to find and analyze cryptographic components in files like `.config`, `.env`, and dependencies, and reports findings back in the form of a CycloneDX CBOM and SARIF report. The action can be configured to fail the job on specific severity levels or exclude certain folders or languages for scanning, and it supports uploading artifacts such as the CBOM and SARIF report for later use.
---


Version updated for **https://github.com/TorvonHQ/scan-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/torvon-scan) to find the latest changes.

## Action Summary

The Torvon/Scan Action is a GitHub Actions tool that scans source code for cryptography use. It uses the Torvon CLI to find and analyze cryptographic components in files like `.config`, `.env`, and dependencies, and reports findings back in the form of a CycloneDX CBOM and SARIF report. The action can be configured to fail the job on specific severity levels or exclude certain folders or languages for scanning, and it supports uploading artifacts such as the CBOM and SARIF report for later use.

## What's Changed

## [1.1.0](https://github.com/TorvonHQ/scan-action/compare/v1.0.0...v1.1.0) (2026-12-10)


### Features

* add exclude and lang inputs ([#3](https://github.com/TorvonHQ/scan-action/issues/3)) ([9c3bbcd](https://github.com/TorvonHQ/scan-action/commit/9c3bbcdc531b9c2b6b4a7fbb8e51f4f64aec3818))
