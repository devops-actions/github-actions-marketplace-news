---
title: Moodle Playground PR Preview
date: 2026-12-31 18:04:50 +00:00
tags:
  - ateeducacion
  - GitHub Actions
draft: false
repo: https://github.com/ateeducacion/action-moodle-playground-pr-preview
marketplace: https://github.com/marketplace/actions/moodle-playground-pr-preview
version: v1.1.1
dependentsNumber: "8"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action adds a "Preview in Moodle Playground" button to pull requests, enabling the testing of Moodle plugins directly in the browser using Moodle Playground. It automates various tasks such as configuring Moodle versions, specifying plugin paths, and handling custom blueprints, making it easier for developers to test their plugins within the Moodle environment without manual setup.
---


Version updated for **https://github.com/ateeducacion/action-moodle-playground-pr-preview** to version **v1.1.1**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/moodle-playground-pr-preview) to find the latest changes.

## Action Summary

This GitHub Action adds a "Preview in Moodle Playground" button to pull requests, enabling the testing of Moodle plugins directly in the browser using Moodle Playground. It automates various tasks such as configuring Moodle versions, specifying plugin paths, and handling custom blueprints, making it easier for developers to test their plugins within the Moodle environment without manual setup.

## What's Changed

## Security

- The bundled `undici` is now 6.29.1 (#74), which fixes three high and two medium severity advisories. See the [undici 6.29.1 release notes](https://github.com/nodejs/undici/releases/tag/v6.29.1).

There are no other changes to the action itself: its source and `action.yml` are the same as in v1.1.0, so you can upgrade without touching your workflow. If you use `@v1`, you get this version automatically.

## Maintenance

- Development dependencies updated: Biome 2.6.12, Vitest 5.1.2 and `@vercel/ncc` 0.45.1.
- `CONTRIBUTING.md` now defines the external contribution policy (#83).

**Full Changelog**: https://github.com/ateeducacion/action-moodle-playground-pr-preview/compare/v1.1.0...v1.1.1

