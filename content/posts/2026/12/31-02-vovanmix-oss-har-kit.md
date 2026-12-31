---
title: HAR Kit (Validate & Redact HAR 1.2)
date: 2026-12-31 02:20:04 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/har-kit
marketplace: https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action provides a zero-dependency tool for validating and sanitizing HAR 1.2 files, including scrubbing sensitive credentials and performing OPSEC hygiene. It automates the process of ensuring that network traces are safe to share by redacting them before uploading CI artifacts. The action supports various runtimes and offers options for pseudonymization and detecting potential leaks in secret data or personal information.
---


Version updated for **https://github.com/vovanmix-oss/har-kit** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/har-kit-validate-redact-har-1-2) to find the latest changes.

## Action Summary

This GitHub Action provides a zero-dependency tool for validating and sanitizing HAR 1.2 files, including scrubbing sensitive credentials and performing OPSEC hygiene. It automates the process of ensuring that network traces are safe to share by redacting them before uploading CI artifacts. The action supports various runtimes and offers options for pseudonymization and detecting potential leaks in secret data or personal information.

## What's Changed

Initial GitHub Marketplace release of `har-kit` (`v0.1.0`).

- Zero-dependency HAR 1.2 validator and deterministic secret/OPSEC sanitizer for browser CI traces
- Runs locally inside GitHub Actions with composite `action/cli.mjs` / `dist/cli.js` execution
- Supports validation and in-place or output-file redaction modes
- MIT licensed, zero telemetry
