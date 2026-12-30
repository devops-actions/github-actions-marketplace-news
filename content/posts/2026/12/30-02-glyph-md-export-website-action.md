---
title: Export Glyph Workspace as Website
date: 2026-12-30 02:30:37 +00:00
tags:
  - glyph-md
  - GitHub Actions
draft: false
repo: https://github.com/glyph-md/export-website-action
marketplace: https://github.com/marketplace/actions/export-glyph-workspace-as-website
version: v0.30.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the export of markdown files into a static website using Glyph, a Markdown-to-HTML converter. It supports rendering features like math, alerts, syntax highlighting, Mermaid diagrams, and resolves links between pages. The action runs under Linux runners and uses the xfvb environment to render the content. Users can specify the input markdown workspace and output directory, set the Glyph release version, and configure timeouts and tokens for API calls. It provides an `index.html` as the root and outputs a shared stylesheet for navigation across pages.
---


Version updated for **https://github.com/glyph-md/export-website-action** to version **v0.30.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/export-glyph-workspace-as-website) to find the latest changes.

## Action Summary

This GitHub Action automates the export of markdown files into a static website using Glyph, a Markdown-to-HTML converter. It supports rendering features like math, alerts, syntax highlighting, Mermaid diagrams, and resolves links between pages. The action runs under Linux runners and uses the xfvb environment to render the content. Users can specify the input markdown workspace and output directory, set the Glyph release version, and configure timeouts and tokens for API calls. It provides an `index.html` as the root and outputs a shared stylesheet for navigation across pages.

## What's Changed

Tracks Glyph [v0.30.0](https://github.com/hamidfzm/glyph/releases/tag/v0.30.0), and installs that release by default.

## What's Changed
* fix: authenticate the release lookup with the workflow token by @hamidfzm in https://github.com/glyph-md/export-website-action/pull/9


**Full Changelog**: https://github.com/glyph-md/export-website-action/compare/v0.29.0...v0.30.0
