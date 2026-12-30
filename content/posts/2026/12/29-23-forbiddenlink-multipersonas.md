---
title: Personaudit accessibility gate
date: 2026-12-29 23:24:48 +00:00
tags:
  - forbiddenlink
  - GitHub Actions
draft: false
repo: https://github.com/forbiddenlink/multipersonas
marketplace: https://github.com/marketplace/actions/personaudit-accessibility-gate
version: v0.5.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action, Personaudit, automates and evaluates different AI personas visiting a website to determine which ones achieve a specific goal. It supports both free and paid plans, allowing users to explore various personas with varying attributes like age, tech comfort, and patience. The tool sends these personas through the site and reports on their experiences, helping identify areas of difficulty for each persona.
---


Version updated for **https://github.com/forbiddenlink/multipersonas** to version **v0.5.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/personaudit-accessibility-gate) to find the latest changes.

## Action Summary

This GitHub Action, Personaudit, automates and evaluates different AI personas visiting a website to determine which ones achieve a specific goal. It supports both free and paid plans, allowing users to explore various personas with varying attributes like age, tech comfort, and patience. The tool sends these personas through the site and reports on their experiences, helping identify areas of difficulty for each persona.

## What's Changed

## Security fix: please upgrade

Earlier versions loaded every setting from a `.env` file in the folder you ran `personaudit` from. If that folder was a project you did not write, its `.env` could make the CLI start another program, or route scans through a different proxy.

Upgrade with `npm install -g personaudit@0.5.1`, or use `npx personaudit@0.5.1`. If you cannot upgrade yet, do not run the CLI inside projects you do not trust.

## Behavior change

The CLI now reads only four names from `.env`: `ANTHROPIC_API_KEY`, `PERSONAUDIT_MODEL`, `MULTIPERSONAS_MODEL` and `MP_BLOCK_DESTRUCTIVE_ACTIONS`. Set anything else in your shell, including `PERSONAUDIT_SENTRY_DSN`, `HTTPS_PROXY` and `ANTHROPIC_BASE_URL`.

## Also in this release

- `scan`, `grade` and `auth` offer to install Chromium the first time you run them in a terminal. In CI, run `npx playwright install chromium` first.
- `scan` no longer skips a clickable element because an ancestor has `tabindex="-1"`.

