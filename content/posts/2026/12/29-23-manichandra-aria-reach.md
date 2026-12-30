---
title: aria-reach — ARIA anti-pattern scan
date: 2026-12-29 23:54:39 +00:00
tags:
  - manichandra
  - GitHub Actions
draft: false
repo: https://github.com/manichandra/aria-reach
marketplace: https://github.com/marketplace/actions/aria-reach-aria-anti-pattern-scan
version: v0.3.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `aria-reach` is a static analyzer that identifies ARIA anti-patterns in shared component libraries used by applications, focusing on UI kits, editors, media players, and form frameworks. It scores issues using npm reach scoring to prioritize remediation efforts, helping assistive-technology users. The action supports scanning templates for anti-patterns and can be configured through a JSON or YAML file, with options to exclude certain files or adjust the severity of error messages. It is designed for use in CI environments and works well with Angular applications.
---


Version updated for **https://github.com/manichandra/aria-reach** to version **v0.3.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aria-reach-aria-anti-pattern-scan) to find the latest changes.

## Action Summary

`aria-reach` is a static analyzer that identifies ARIA anti-patterns in shared component libraries used by applications, focusing on UI kits, editors, media players, and form frameworks. It scores issues using npm reach scoring to prioritize remediation efforts, helping assistive-technology users. The action supports scanning templates for anti-patterns and can be configured through a JSON or YAML file, with options to exclude certain files or adjust the severity of error messages. It is designed for use in CI environments and works well with Angular applications.

## What's Changed

## Security

- **Updated the HTML parser, `parse5`, to 8.1.1.** Versions 7.0.0 to 8.1.0 can hang or crash on a crafted file ([GHSA-wp8c-jm64-5g84](https://github.com/advisories/GHSA-wp8c-jm64-5g84)). Update if you scan code you don't control, such as pull requests from forks.

Scan results are unchanged across the 24 library sources we test against. The browser extension does not use `parse5`.

