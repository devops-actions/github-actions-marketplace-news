---
title: The Accessibility Company scan
date: 2026-12-10 07:09:06 +00:00
tags:
  - theaccessibilitycompany
  - GitHub Actions
draft: false
repo: https://github.com/theaccessibilitycompany/tac-scan-action
marketplace: https://github.com/marketplace/actions/the-accessibility-company-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action scans a deploy preview's accessibility violations and fails the pull request if it introduces new issues. It uses The Accessibility Company's API to check for accessibility compliance and can comment on pull requests with detailed findings and recommendations. The action is configured through inputs for webhook token, deployment URL, severity threshold, maximum allowed new findings, and comment posting options.
---


Version updated for **https://github.com/theaccessibilitycompany/tac-scan-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/the-accessibility-company-scan) to find the latest changes.

## Action Summary

This GitHub Action scans a deploy preview's accessibility violations and fails the pull request if it introduces new issues. It uses The Accessibility Company's API to check for accessibility compliance and can comment on pull requests with detailed findings and recommendations. The action is configured through inputs for webhook token, deployment URL, severity threshold, maximum allowed new findings, and comment posting options.

## What's Changed

Initial release of the official GitHub Action for [The Accessibility Company](https://theaccessibility.company).

### What's included
- **Baseline-aware PR gate:** Scans your deploy preview URL via `@theaccessibilitycompany/scan-ci@1` and fails the check only when new violations at or above `fail-on-severity` (default `serious`) exceed `max-new` (default `0`).
- **Automated PR summary comment:** Posts (and updates in place) violation/incomplete/pass counts, baseline delta (new, fixed, persisting), and top findings with selectors and WCAG Understanding links.
- **Advisory virtual screen reader diff & Review verdicts:** Includes a collapsible line-by-line virtual screen reader transcript diff alongside overlapping prior human Review verdicts on that page.
- **Node 22+ / zero runtime dependencies:** Full setup and CI documentation at [docs.theaccessibility.company/guides/cli](https://docs.theaccessibility.company/guides/cli/).
