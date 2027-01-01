---
title: AI Pine Script Auditor
date: 2027-01-01 02:51:52 +00:00
tags:
  - AKzar1el
  - GitHub Actions
draft: false
repo: https://github.com/AKzar1el/ai-pinescript-auditor
marketplace: https://github.com/marketplace/actions/ai-pine-script-auditor
version: v1.0.3
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action reviews Pine Script files in pull requests, detecting potential issues such as repainting, lookahead bias, strategy logic errors, and suggesting migrations from older versions to v6. It leverages AI models to provide audit reports and helps maintain code quality for TradingView scripts. The action supports various API providers and requires an API key for each one.
---


Version updated for **https://github.com/AKzar1el/ai-pinescript-auditor** to version **v1.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-pine-script-auditor) to find the latest changes.

## Action Summary

This GitHub Action reviews Pine Script files in pull requests, detecting potential issues such as repainting, lookahead bias, strategy logic errors, and suggesting migrations from older versions to v6. It leverages AI models to provide audit reports and helps maintain code quality for TradingView scripts. The action supports various API providers and requires an API key for each one.

## What's Changed

## Changes
- Fix conflicting pnpm configuration and use frozen installs with Node.js 24.
- Remove tracked generated dependencies; update the Action toolkit and bundler.
- Fetch changed Pine Script files at the PR head, paginate results and reject unknown providers.
- Report provider failures accurately without logging raw response bodies; pass the Gemini key in a header.
- Include third-party license notices and clarify the review workflow and privacy requirements.

## Verification
11 offline fixture tests cover all six provider routes, errors, pagination and exclusions. A clean rebuild reproduced the bundle byte-for-byte; the dependency audit reported zero advisories. GitHub CI passed. No live model APIs were called.

Use `AKzar1el/ai-pinescript-auditor@v1.0.3` with an available model ID. The ZIP contains the bundled Action and license notices; SHA256SUMS verifies the archive.

Full changes: https://github.com/AKzar1el/ai-pinescript-auditor/pull/1
