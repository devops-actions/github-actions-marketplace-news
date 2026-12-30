---
title: A11yEco WCAG 2.2 Accessibility Scan
date: 2026-12-29 23:49:29 +00:00
tags:
  - amber1rn14is015
  - GitHub Actions
draft: false
repo: https://github.com/amber1rn14is015/a11yeco-action
marketplace: https://github.com/marketplace/actions/a11yeco-wcag-2-2-accessibility-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates WCAG 2.2 accessibility testing using A11yEco CLI, Axe-Core, and Playwright. It crawls web pages or sitemaps, checks conformance levels, and generates SARIF reports. The action can fail on new violations or those exceeding a specified severity threshold, and it supports baseline regression gating.
---


Version updated for **https://github.com/amber1rn14is015/a11yeco-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/a11yeco-wcag-2-2-accessibility-scan) to find the latest changes.

## Action Summary

This GitHub Action automates WCAG 2.2 accessibility testing using A11yEco CLI, Axe-Core, and Playwright. It crawls web pages or sitemaps, checks conformance levels, and generates SARIF reports. The action can fail on new violations or those exceeding a specified severity threshold, and it supports baseline regression gating.

## What's Changed

Initial release of the A11yEco WCAG 2.2 GitHub Action powered by @a11yeco/cli, axe-core, and Playwright. Supports multi-page sitemap/link crawling, fingerprint baseline gating (--fail-on-new), and SARIF 2.1.0 upload for GitHub Code Scanning.
