---
title: CI Report Kit (SARIF 2.1.0 & JUnit XML)
date: 2026-12-31 17:20:35 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/ci-report-kit
marketplace: https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml
version: v0.1.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action is a zero-dependency tool that provides ESM-based utilities for building, validating, and merging SARIF 2.1.0 and JUnit XML reports across various Node.js runtimes including Node 20-24+, Bun, Deno, and Web-Standards. It includes features like strict SARIF validation, XML parsing with special handling of forbidden characters, bidirectional conversion between SARIF and JUnit formats, and automatic deduplication of results in multi-shard scenarios. The action supports multiple commands for validating, merging, converting, and annotating reports, making it versatile for CI/CD pipelines.
---


Version updated for **https://github.com/vovanmix-oss/ci-report-kit** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml) to find the latest changes.

## Action Summary

This GitHub Action is a zero-dependency tool that provides ESM-based utilities for building, validating, and merging SARIF 2.1.0 and JUnit XML reports across various Node.js runtimes including Node 20-24+, Bun, Deno, and Web-Standards. It includes features like strict SARIF validation, XML parsing with special handling of forbidden characters, bidirectional conversion between SARIF and JUnit formats, and automatic deduplication of results in multi-shard scenarios. The action supports multiple commands for validating, merging, converting, and annotating reports, making it versatile for CI/CD pipelines.

## What's Changed

### Bug Fixes & Hardening
- Guard location-less `physicalLocation` objects across `mergeSarifLogs`, `sarifToJUnit`, and `sarifToGitHubAnnotations`.
- Inherit `rule.defaultConfiguration.level` per OASIS SARIF 2.1.0 §3.27.10 when `result.level` is omitted.
- Preserve Windows drive prefixes (`C:\...`) in `junitToSarif` stack-trace extraction so `workspaceRoot` strips cleanly on Windows runners.
- Accept OASIS SARIF 2.1.0 §3.11.8 `message.id`-only results and omit `driver.semanticVersion` for non-SemVer build tags.
