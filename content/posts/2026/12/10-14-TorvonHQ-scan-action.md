---
title: Torvon/Scan
date: 2026-12-10 14:44:44 +00:00
tags:
  - TorvonHQ
  - GitHub Actions
draft: false
repo: https://github.com/TorvonHQ/scan-action
marketplace: https://github.com/marketplace/actions/torvon-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action scans source, configuration, and dependency files to identify cryptography use and produces a Cryptography Bill of Materials (CBOM) in CycloneDX format. It helps detect vulnerabilities by analyzing code changes and provides detailed findings that can be reviewed directly within the GitHub interface or used for security reports. The action supports various severity levels and can fail jobs based on findings, with options to upload results to code scanning and store them as artifacts.
---


Version updated for **https://github.com/TorvonHQ/scan-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/torvon-scan) to find the latest changes.

## Action Summary

This GitHub Action scans source, configuration, and dependency files to identify cryptography use and produces a Cryptography Bill of Materials (CBOM) in CycloneDX format. It helps detect vulnerabilities by analyzing code changes and provides detailed findings that can be reviewed directly within the GitHub interface or used for security reports. The action supports various severity levels and can fail jobs based on findings, with options to upload results to code scanning and store them as artifacts.

## What's Changed

## 1.0.0 (2026-12-09)


### Features

* add torvon/scan composite action ([aaa4ba3](https://github.com/TorvonHQ/scan-action/commit/aaa4ba31f0741ad5db6bf077ac83ea980435c3ab))


### Bug Fixes

* extract the windows zip without unzip ([9c3c3e7](https://github.com/TorvonHQ/scan-action/commit/9c3c3e7d35916d452c19d8106082cfd2e2ce585e))
* update torvon cli to 0.1.1 ([#2](https://github.com/TorvonHQ/scan-action/issues/2)) ([5684a52](https://github.com/TorvonHQ/scan-action/commit/5684a52dd79d7ff0ea02a8b4d9c0acd476d21bd8))
