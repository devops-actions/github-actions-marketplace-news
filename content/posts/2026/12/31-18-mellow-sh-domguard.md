---
title: domguard Check
date: 2026-12-31 18:33:20 +00:00
tags:
  - mellow-sh
  - GitHub Actions
draft: false
repo: https://github.com/mellow-sh/domguard
marketplace: https://github.com/marketplace/actions/domguard-check
version: v0.2.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, domguard, uses Headless Chromium to check for rendering issues in web pages, such as horizontal scrollbars, text clipping, accessibility anomalies, and missing facts after edits. It automates testing across multiple viewports (desktop, tablet, phone) and provides actionable CSS selectors for detected errors. The tool helps developers catch issues before deployment by running locally on Python with Playwright and other libraries.
---


Version updated for **https://github.com/mellow-sh/domguard** to version **v0.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/domguard-check) to find the latest changes.

## Action Summary

This GitHub Action, domguard, uses Headless Chromium to check for rendering issues in web pages, such as horizontal scrollbars, text clipping, accessibility anomalies, and missing facts after edits. It automates testing across multiple viewports (desktop, tablet, phone) and provides actionable CSS selectors for detected errors. The tool helps developers catch issues before deployment by running locally on Python with Playwright and other libraries.

## What's Changed

## What's new in v0.2.2

Added the `RTL_BIDI_UNISOLATED` rule (default on). Inside effective `dir="rtl"`, it flags unisolated phone numbers, prices, order IDs, URLs, emails, and multi-word English product names. Each finding points to the matching selector and suggests `<bdi>`, `dir="ltr"`, `dir="auto"`, or inline `unicode-bidi: isolate`.

Added an opt-in `--stress-rtl` flag (default off). It replaces visible leaf RTL text in memory with longer Arabic diacritics and mixed English strings. It re-runs layout checks, tags new failures as `STRESS_RTL`, and restores the DOM afterward. Form fields, code blocks, scripts, editable regions, and hidden nodes are skipped. No network requests run.

The new option is wired through the CLI (`--stress-rtl`), MCP (`stress_rtl`), Python API (`stress_rtl=True`), and GitHub Action (`stress-rtl: "true"`). Renamed the Action to `domguard Check` for GitHub Marketplace uniqueness, trimmed the `action.yml` description to 116 characters, and switched relative README links to absolute GitHub URLs.
