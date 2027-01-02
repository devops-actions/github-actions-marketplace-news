---
title: "Schemacast Visual Diff"
date: 2027-01-01 23:12:34 +00:00
tags:
  - "wzohny"
  - GitHub Actions
draft: false
repo: "https://github.com/wzohny/schemacast-action"
marketplace: "https://github.com/marketplace/actions/schemacast-visual-diff"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action automates the creation of visual diffs between two JSON files using Schemacast to render charts, KPI grids, tables, and more. It generates SVG files that are stored in an orphan branch or can be linked directly from the PR comment and Job Summary. The action supports single snapshots and visual diffs, with options for light/dark mode awareness, sticky comments, and different report IDs for multiple reports on a single PR."
---


Version updated for **https://github.com/wzohny/schemacast-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/schemacast-visual-diff) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of visual diffs between two JSON files using Schemacast to render charts, KPI grids, tables, and more. It generates SVG files that are stored in an orphan branch or can be linked directly from the PR comment and Job Summary. The action supports single snapshots and visual diffs, with options for light/dark mode awareness, sticky comments, and different report IDs for multiple reports on a single PR.

## What's Changed

First release of **Schemacast Visual Diff** — turn any CI JSON or before/after snapshot into auto-themed light/dark SVG visuals and sticky PR summaries, with zero browser dependencies and zero chart config.

### Highlights
- **Automatic visual inference & diffs:** Powered by `@schemacast/core@0.12.1` (`cast` and `castDiff`) — supports KPI grids, bar/line/pie charts, tables, graphs, flows, and composite dashboards.
- **Zero-DOM Pure-SVG rendering:** Generates standalone light and dark SVGs in pure Node 24 (`@schemacast/core/svg`) and embeds them in PR comments with GitHub's `<picture>` tag so they adapt to each reviewer's theme automatically.
- **Sticky PR comments & Job Summary:** Updates one comment per `report-id` across pushes (never spams PRs) and always writes to `$GITHUB_STEP_SUMMARY`.
- **Zero-infrastructure storage & fork-PR safe:** Stores SVGs on a dedicated orphan branch (`schemacast-reports`) with `[skip ci]` commits, or runs Markdown-only (`svg-storage: none`) with zero repo writes. Falls back cleanly to Job Summary on read-only fork PR tokens.

### Quick start
```yaml
- uses: wzohny/schemacast-action@v1
  with:
    before: baseline.json
    after: current.json
    title: "Bundle & Performance Diff"
