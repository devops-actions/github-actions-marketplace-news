---
title: TolkBot Validate
date: 2026-12-07 14:21:19 +00:00
tags:
  - tolkbot
  - GitHub Actions
draft: false
repo: https://github.com/tolkbot/action
marketplace: https://github.com/marketplace/actions/tolkbot-validate
version: v1.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks i18n files in a repository to ensure translations are complete, accurate, and free of errors. It uses `tolkbot validate` from the TolkBot CLI to identify missing placeholders, parse issues, and compare base locales. The action runs on any repository and can be configured for strict mode and specific working directories. It provides detailed annotations in GitHub checks and outputs summary statistics.
---


Version updated for **https://github.com/tolkbot/action** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tolkbot-validate) to find the latest changes.

## Action Summary

This GitHub Action checks i18n files in a repository to ensure translations are complete, accurate, and free of errors. It uses `tolkbot validate` from the TolkBot CLI to identify missing placeholders, parse issues, and compare base locales. The action runs on any repository and can be configured for strict mode and specific working directories. It provides detailed annotations in GitHub checks and outputs summary statistics.

## What's Changed

Runs `tolkbot@0.19.0`. Workflows on `v1` get this release.
