---
title: CI Report Kit (SARIF 2.1.0 & JUnit XML)
date: 2026-12-31 02:47:51 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/ci-report-kit
marketplace: https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is a zero-dependency tool designed to convert between SARIF and JUnit XML formats, validate SARIF logs, merge sharded CI runs, deduplicate results, and generate GitHub Actions annotations. It supports Node.js 20-24+, Bun, Deno, and Web-Standards runtimes, ensuring strict ESM compliance and no external dependencies.
---


Version updated for **https://github.com/vovanmix-oss/ci-report-kit** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml) to find the latest changes.

## Action Summary

This GitHub Action is a zero-dependency tool designed to convert between SARIF and JUnit XML formats, validate SARIF logs, merge sharded CI runs, deduplicate results, and generate GitHub Actions annotations. It supports Node.js 20-24+, Bun, Deno, and Web-Standards runtimes, ensuring strict ESM compliance and no external dependencies.

## What's Changed

Initial GitHub Marketplace release of `ci-report-kit` (`v0.1.0`).

- Zero-dependency OASIS SARIF 2.1.0 and JUnit XML validator, merger, converter, and GitHub Actions annotator
- Runs locally inside GitHub Actions with composite `action/cli.mjs` / `dist/cli.js` execution
- Built for deterministic CI artifact checking and workflow annotations
- MIT licensed, zero telemetry
