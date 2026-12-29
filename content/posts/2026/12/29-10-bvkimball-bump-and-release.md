---
title: Bump And Release
date: 2026-12-29 10:52:20 +00:00
tags:
  - bvkimball
  - GitHub Actions
draft: false
repo: https://github.com/bvkimball/bump-and-release
marketplace: https://github.com/marketplace/actions/bump-and-release
version: v1.0.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 12
actionSummary: |
  The `bump-and-release` GitHub Action automates the process of publishing npm packages and deploying documentation to GitHub Pages. It checks for the latest version, updates the version number based on commit messages, publishes to npm, tags the release, and optionally builds and deploys a demo site. The action requires GitHub token and NPM authentication tokens as secrets, and configuration is done via `bump.json`.
---


Version updated for **https://github.com/bvkimball/bump-and-release** to version **v1.0.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **12**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bump-and-release) to find the latest changes.

## Action Summary

The `bump-and-release` GitHub Action automates the process of publishing npm packages and deploying documentation to GitHub Pages. It checks for the latest version, updates the version number based on commit messages, publishes to npm, tags the release, and optionally builds and deploys a demo site. The action requires GitHub token and NPM authentication tokens as secrets, and configuration is done via `bump.json`.

## What's Changed

- chore(release): 1.0.1 (11cff34)
- fix(spawn): fixing spawn vs exec (dd70475)
- test (decb52b)
- chore(release): 1.0.0 (c2cdc49)
- fix: switch exec to spawn (d0be934)
- fix: appname works again (8eca483)
- !: docs now supports `prepublish` commands as string or array. removed `build` option. (9c535c3)
- fix: remove prod build by default (c99b545)
- fix: base-href should use pkg-name as base of base (908bf9b)
- fix: angular preset should use correct app name (7cb97a5)
