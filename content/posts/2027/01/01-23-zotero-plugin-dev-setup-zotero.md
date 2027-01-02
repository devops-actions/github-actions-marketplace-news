---
title: "Setup Zotero"
date: 2027-01-01 23:34:52 +00:00
tags:
  - "zotero-plugin-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/zotero-plugin-dev/setup-zotero"
marketplace: "https://github.com/marketplace/actions/setup-zotero"
version: "v2.0.0"
dependentsNumber: "3"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action downloads and sets up Zotero for plugin development and testing, supporting various platforms including Windows, macOS, and Linux. It automates the installation of the latest version or a specific channel, providing options for architecture and cache management. The action outputs key paths and versions, making it easier to integrate into CI/CD pipelines for Zotero-based projects."
---


Version updated for **https://github.com/zotero-plugin-dev/setup-zotero** to version **v2.0.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-zotero) to find the latest changes.

## Action Summary

This GitHub Action downloads and sets up Zotero for plugin development and testing, supporting various platforms including Windows, macOS, and Linux. It automates the installation of the latest version or a specific channel, providing options for architecture and cache management. The action outputs key paths and versions, making it easier to integrate into CI/CD pipelines for Zotero-based projects.

## What's Changed

Breaking: default to the beta channel.

Plugin development targets Zotero beta, and `zotero-plugin-scaffold` already
recommends the beta channel. Workflows that omit `channel` now install the
latest beta build instead of the latest release build.

- Change the fallback channel from `release` to `beta`
- Pinned `zotero-version` inputs still infer their channel (`-beta` → `beta`,
  `-dev` or other prerelease → `dev`, stable → `release`), so they are
  unaffected
- Update docs and rebuild `dist/index.mjs`

BREAKING CHANGE: omitting `channel` now resolves to `beta` instead of
`release`.

