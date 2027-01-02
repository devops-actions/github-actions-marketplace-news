---
title: "XWatch by Xtarwall"
date: 2027-01-02 09:19:19 +00:00
tags:
  - "xtarwall"
  - GitHub Actions
draft: false
repo: "https://github.com/xtarwall/xwatch"
marketplace: "https://github.com/marketplace/actions/xwatch-by-xtarwall"
version: "v0.2.15"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**XWatch automates security checks on apps and their changes, identifying and fixing vulnerabilities. It runs locally or in CI/CD pipelines without AI keys or setup, providing an honest assessment of app weaknesses.**"
---


Version updated for **https://github.com/xtarwall/xwatch** to version **v0.2.15**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/xwatch-by-xtarwall) to find the latest changes.

## Action Summary

**XWatch automates security checks on apps and their changes, identifying and fixing vulnerabilities. It runs locally or in CI/CD pipelines without AI keys or setup, providing an honest assessment of app weaknesses.**

## What's Changed

- With your own OpenAI key and no model named, XWatch now uses `gpt-6-luna`. OpenAI shut down the earlier default,
  `gpt-5-nano`, on 11 December 2026. If you set `XTARWALL_MODEL_CHEAP=openai:gpt-5-nano` yourself, change it too.
- Terraform and Bicep: `protocol = -1` is read as "every protocol", a `for` expression over several lines is read, and a
  list that contains the text "for" stays a list. Thanks to Istiak Ahamed (#94).
- `xwatch scan --json` reports `"exitCode": 2` when the ledger does not verify, the same as the process. Thanks to Istiak
  Ahamed (#84).
- `ajv`, `cross-spawn` and `hono` are updated to the versions with their published security fixes.

