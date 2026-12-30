---
title: E2E Skills static scan
date: 2026-12-29 23:50:52 +00:00
tags:
  - voidmatcha
  - GitHub Actions
draft: false
repo: https://github.com/voidmatcha/e2e-skills
marketplace: https://github.com/marketplace/actions/e2e-skills-static-scan
version: v3.13.0
dependentsNumber: "0"
actionSummary: |
  This GitHub Action helps identify and track potential "false greens" in E2E tests, which are test results that pass without actually exercising the feature or identifying issues. It automates the process of scanning test code to find gaps in coverage that could lead to false positives, helping developers catch bugs before they affect users.
---


Version updated for **https://github.com/voidmatcha/e2e-skills** to version **v3.13.0**.

- This action is used across all versions by **0** repositories.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/e2e-skills-static-scan) to find the latest changes.

## Action Summary

This GitHub Action helps identify and track potential "false greens" in E2E tests, which are test results that pass without actually exercising the feature or identifying issues. It automates the process of scanning test code to find gaps in coverage that could lead to false positives, helping developers catch bugs before they affect users.

## What's Changed

- The scanner gives a nonblocking P2 hint when a test promises deletion but ends with a click (`#2`). Swallowing the test’s own `throw` in an empty or logging-only `catch` is a P0 candidate (`#3`). Only the `p0-candidate` policy can fail CI on it.
- Review and generation check that an item existed before deletion and is gone after any refresh. They also check required field preservation, exact counts, bulk selection, initial focus and active filters.
- The reviewer explains which bugs a test could miss and whether other tests cover its top concerns. Repairs use independent checks and preserve exact whitespace when retrying `innerText()`.
- The scanner recognizes named Cypress command handlers and explains how to include shared helpers in a rescan without expanding read access automatically.

