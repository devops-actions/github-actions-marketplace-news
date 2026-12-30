---
title: Banderole Node.js executable
date: 2026-12-30 17:59:13 +00:00
tags:
  - zhom
  - GitHub Actions
draft: false
repo: https://github.com/zhom/banderole-action
marketplace: https://github.com/marketplace/actions/banderole-node-js-executable
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Banderole GitHub Action automates the creation of platform-specific executables from a Node.js project using Banderole. It bundles the app, dependencies, and Node.js into archives for Linux, macOS, and Windows, facilitating easy distribution to users who do not need Node.js installed. The action supports building on multiple systems by specifying their configurations in the job setup.
---


Version updated for **https://github.com/zhom/banderole-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/banderole-node-js-executable) to find the latest changes.

## Action Summary

The Banderole GitHub Action automates the creation of platform-specific executables from a Node.js project using Banderole. It bundles the app, dependencies, and Node.js into archives for Linux, macOS, and Windows, facilitating easy distribution to users who do not need Node.js installed. The action supports building on multiple systems by specifying their configurations in the job setup.

## What's Changed

Uses Banderole 0.5. The new input `include` packs files and directories besides the build directory, for example `include: templates locales`.
