---
title: Setup UniPkg
date: 2027-01-01 17:20:49 +00:00
tags:
  - snowdreamtech
  - GitHub Actions
draft: false
repo: https://github.com/snowdreamtech/setup-unipkg
marketplace: https://github.com/marketplace/actions/setup-unipkg
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action "setup-unipkg" automates the installation and configuration of UniPkg, a runtime and tools manager. It automatically detects the best install method based on available runtimes and supports multiple methods such as npm, pip (coming soon), GitHub Release, and go install. The action also provides caching capabilities for faster repeated runs and can be configured with various options like specifying version, proxy settings, cache management, and custom cache key templates.
---


Version updated for **https://github.com/snowdreamtech/setup-unipkg** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-unipkg) to find the latest changes.

## Action Summary

The GitHub Action "setup-unipkg" automates the installation and configuration of UniPkg, a runtime and tools manager. It automatically detects the best install method based on available runtimes and supports multiple methods such as npm, pip (coming soon), GitHub Release, and go install. The action also provides caching capabilities for faster repeated runs and can be configured with various options like specifying version, proxy settings, cache management, and custom cache key templates.

## What's Changed

## 1.0.0 (2027-01-01)


### Features

* adapt setup-unigo template for setup-unipkg ([8eedb74](https://github.com/snowdreamtech/setup-unipkg/commit/8eedb7452fccd58e124f280af506885eaaa3ef19))
* initialize setup-unigo without committed dist or speckit files ([8beade3](https://github.com/snowdreamtech/setup-unipkg/commit/8beade35daf4a87a86b565fbd7ca315b028de9cb))


### Bug Fixes

* **curl:** force HTTP/1.1 and add retries for GitHub API/release calls ([168cf1d](https://github.com/snowdreamtech/setup-unipkg/commit/168cf1d7dacc4945c93d996d8c08c071c5e0ccf5))
* **go:** fallback to git source build when go install fails ([313deb8](https://github.com/snowdreamtech/setup-unipkg/commit/313deb87874f78b3f44968de2a133f2a983b2c20))
* **release:** align asset naming with goreleaser template ([12d4d0a](https://github.com/snowdreamtech/setup-unipkg/commit/12d4d0a4fa9d6ee5205bd8a84d66e0341f51ae36))
* **release:** use tar/powershell for zip extraction and add typecheck ([5fde88a](https://github.com/snowdreamtech/setup-unipkg/commit/5fde88a508399a1dda27a63d942239fd34240e12))
