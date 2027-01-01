---
title: Setup UniRTM
date: 2027-01-01 01:38:57 +00:00
tags:
  - snowdreamtech
  - GitHub Actions
draft: false
repo: https://github.com/snowdreamtech/setup-unirtm
marketplace: https://github.com/marketplace/actions/setup-unirtm
version: v1.0.0
dependentsNumber: "42"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `setup-unirtm` automates the installation and configuration of UniRTM, a runtime and tools manager. It detects the best install method based on available runtimes and supports multiple methods including npm, pip, GitHub Release, and Go install. The action also includes features for GitHub Proxy support, caching with customizable key templates, and cross-platform capabilities across Linux, macOS, and Windows.
---


Version updated for **https://github.com/snowdreamtech/setup-unirtm** to version **v1.0.0**.

- This action is used across all versions by **42** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-unirtm) to find the latest changes.

## Action Summary

The GitHub Action `setup-unirtm` automates the installation and configuration of UniRTM, a runtime and tools manager. It detects the best install method based on available runtimes and supports multiple methods including npm, pip, GitHub Release, and Go install. The action also includes features for GitHub Proxy support, caching with customizable key templates, and cross-platform capabilities across Linux, macOS, and Windows.

## What's Changed

## 1.0.0 (2026-12-31)


### Features

* add install, install_args, and trust inputs ([540cad1](https://github.com/snowdreamtech/setup-unirtm/commit/540cad14db8f6735d5ac938da047bd4ac3c3d113))
* add mise config discovery and cache key variables ([3eee989](https://github.com/snowdreamtech/setup-unirtm/commit/3eee9896b3b07557ff1e4650eabf42e4612fff1a))


### Bug Fixes

* **curl:** force HTTP/1.1 and add retries for GitHub API/release calls ([634ded4](https://github.com/snowdreamtech/setup-unirtm/commit/634ded4e46a32a392ac30825d099609bcbfa96df))
* **release:** align asset naming with goreleaser template ([fb3b146](https://github.com/snowdreamtech/setup-unirtm/commit/fb3b1462edc119e84aacc4b6dccbe15ea5e57b92))
