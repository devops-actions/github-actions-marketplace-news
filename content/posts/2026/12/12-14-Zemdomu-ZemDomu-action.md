---
title: ZemDomu Lint
date: 2026-12-12 14:41:27 +00:00
tags:
  - Zemdomu
  - GitHub Actions
draft: false
repo: https://github.com/Zemdomu/ZemDomu-action
marketplace: https://github.com/marketplace/actions/zemdomu-lint
version: v0.4.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, ZemDomu, automates semantic accessibility checks on HTML, JSX, TSX, and Vue source files in pull requests. It surfaces issues as pull-request annotations and SARIF reports, helping teams enforce accessibility standards before merge. The action supports cross-component analysis for React and Vue projects and is designed to complement manual testing but not replace it.
---


Version updated for **https://github.com/Zemdomu/ZemDomu-action** to version **v0.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zemdomu-lint) to find the latest changes.

## Action Summary

This GitHub Action, ZemDomu, automates semantic accessibility checks on HTML, JSX, TSX, and Vue source files in pull requests. It surfaces issues as pull-request annotations and SARIF reports, helping teams enforce accessibility standards before merge. The action supports cross-component analysis for React and Vue projects and is designed to complement manual testing but not replace it.

## What's Changed

## 0.4.0

### Feature

- Feature: run 18 Core 2.2.0 accessibility checks (ZMD023–ZMD040) and report the findings as pull-request annotations and SARIF.
- Feature: configure page routes and entry files for checks that need a resolved page, including missing ARIA reference targets (ZMD025).

