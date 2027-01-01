---
title: Deus Commit Chart
date: 2027-01-01 10:03:46 +00:00
tags:
  - dturovskiy
  - GitHub Actions
draft: false
repo: https://github.com/dturovskiy/deus-commit-chart
marketplace: https://github.com/marketplace/actions/deus-commit-chart
version: v1.5.4
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  Deus Commit Chart automates the creation of static GitHub contribution charts using pre-generated SVGs and a self-contained interactive HTML report. It eliminates the need for third-party runtime services, allowing users to generate accurate daily activity bars and trends for 30, 90, or 365 days. The action supports local repository mode and provides an interactive report that can be updated manually via GitHub Actions or scheduled checks.
---


Version updated for **https://github.com/dturovskiy/deus-commit-chart** to version **v1.5.4**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deus-commit-chart) to find the latest changes.

## Action Summary

Deus Commit Chart automates the creation of static GitHub contribution charts using pre-generated SVGs and a self-contained interactive HTML report. It eliminates the need for third-party runtime services, allowing users to generate accurate daily activity bars and trends for 30, 90, or 365 days. The action supports local repository mode and provides an interactive report that can be updated manually via GitHub Actions or scheduled checks.

## What's Changed

## Fixes
- Validate complete, typed manifest metadata and exact range-to-SVG/HTML correspondence, including source, user, dates and partial-day state.
- Reject rehashed malformed SVG and invalid XML characters before publication; allow legitimate title text containing NaN or Infinity.
- Reject shallow local Git history and independently report inability to determine history completeness, before producing new chart files or Action outputs. GraphQL mode remains independent of checkout depth.
- Clarify local author filtering and migration from the historical signed v1/v1.4.1 alias.

## Installation
Pin the verified release commit:
```yaml
uses: dturovskiy/deus-commit-chart@b7ebdd6746cfc25360642429186b6599f5ba22d1 # v1.5.4
```
For local mode use a complete checkout (fetch-depth: 0). The optional author input is a Git regular expression. Publishing remains explicit in the caller workflow. Existing 15 inputs and two outputs are unchanged; no new dependencies or scheduling.

## Validation
- [GitHub-hosted Smoke](https://github.com/dturovskiy/deus-commit-chart/actions/runs/53043273929): Node 22.24.0, 170/170 check and test, 23/23 Python, sandboxed real Chromium both themes.
- [Exact-SHA remote consumer](https://github.com/dturovskiy/deus-commit-chart/actions/runs/53044471541): successful local Git and authenticated GraphQL, verified assets/XML, daily-aggregates-only privacy and independent captured live API check.
- Native sandboxed Chromium through the approved physical Ubuntu route, both themes, independently accepted.

The signed historical v1 alias remains at v1.4.1. No historical tags moved. Prior public Git revisions and cached copies are not erased by upgrading.
