---
title: Setup UniGo
date: 2026-12-31 17:51:51 +00:00
tags:
  - snowdreamtech
  - GitHub Actions
draft: false
repo: https://github.com/snowdreamtech/setup-unigo
marketplace: https://github.com/marketplace/actions/setup-unigo
version: v1.2.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `setup-unigo` automates the installation and configuration of UniGo, a runtime and tools manager. It supports various installation methods (npm, pip, GitHub Release, go install) and includes features like smart auto-detection, caching, and support for GitHub proxies to handle restricted networks.
---


Version updated for **https://github.com/snowdreamtech/setup-unigo** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-unigo) to find the latest changes.

## Action Summary

The GitHub Action `setup-unigo` automates the installation and configuration of UniGo, a runtime and tools manager. It supports various installation methods (npm, pip, GitHub Release, go install) and includes features like smart auto-detection, caching, and support for GitHub proxies to handle restricted networks.

## What's Changed

## [1.2.0](https://github.com/snowdreamtech/setup-unigo/compare/v1.1.0...v1.2.0) (2026-12-31)


### Features

* initialize setup-unigo without committed dist or speckit files ([8beade3](https://github.com/snowdreamtech/setup-unigo/commit/8beade35daf4a87a86b565fbd7ca315b028de9cb))


### Bug Fixes

* **curl:** force HTTP/1.1 and add retries for GitHub API/release calls ([168cf1d](https://github.com/snowdreamtech/setup-unigo/commit/168cf1d7dacc4945c93d996d8c08c071c5e0ccf5))
* **go:** fallback to git source build when go install fails ([313deb8](https://github.com/snowdreamtech/setup-unigo/commit/313deb87874f78b3f44968de2a133f2a983b2c20))
* **release:** align asset naming with goreleaser template ([12d4d0a](https://github.com/snowdreamtech/setup-unigo/commit/12d4d0a4fa9d6ee5205bd8a84d66e0341f51ae36))
* **release:** use tar/powershell for zip extraction and add typecheck ([5fde88a](https://github.com/snowdreamtech/setup-unigo/commit/5fde88a508399a1dda27a63d942239fd34240e12))
