---
title: Cloud Cache Action
date: 2026-12-05 22:16:38 +00:00
tags:
  - xSAVIKx
  - GitHub Actions
draft: false
repo: https://github.com/xSAVIKx/cloud-cache-action
marketplace: https://github.com/marketplace/actions/cloud-cache-action
version: v1.12.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action is a drop-in replacement for the `actions/cache` action that stores CI caches in any S3-compatible bucket. It allows users to manage their cache storage more efficiently and cost-effectively, with no limit on cache size compared to GitHub Actions' built-in cache service. The key capabilities include maintaining compatibility with existing workflows, allowing users to migrate easily using AI tools, and providing flexibility in selecting the appropriate storage provider for their needs.
---


Version updated for **https://github.com/xSAVIKx/cloud-cache-action** to version **v1.12.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cloud-cache-action) to find the latest changes.

## Action Summary

This GitHub Action is a drop-in replacement for the `actions/cache` action that stores CI caches in any S3-compatible bucket. It allows users to manage their cache storage more efficiently and cost-effectively, with no limit on cache size compared to GitHub Actions' built-in cache service. The key capabilities include maintaining compatibility with existing workflows, allowing users to migrate easily using AI tools, and providing flexibility in selecting the appropriate storage provider for their needs.

## What's Changed

## [1.12.0](https://github.com/xSAVIKx/cloud-cache-action/compare/v1.11.1...v1.12.0) (2026-12-05)


### Added

* add an aws-emulator provider preset for the local AWS Emulator ([#51](https://github.com/xSAVIKx/cloud-cache-action/issues/51)) ([39728ed](https://github.com/xSAVIKx/cloud-cache-action/commit/39728ed073426118477c5b13207ca7d025e4cee0))
* replace a cache object that fails the integrity check, and add delete-corrupt-cache ([#73](https://github.com/xSAVIKx/cloud-cache-action/issues/73)) ([af368a8](https://github.com/xSAVIKx/cloud-cache-action/commit/af368a8eee461213b54d4494588daf1f1bc71c43))


### Fixed

* **cli:** a help text for each command, with a description for each flag ([#69](https://github.com/xSAVIKx/cloud-cache-action/issues/69)) ([e60bfe7](https://github.com/xSAVIKx/cloud-cache-action/commit/e60bfe7cbe40fe1897add618442c5510bf9a4157))
* **cli:** stop save when the outputs file fails, let save flags win, check the cache service at once, and reject GitHub-only flags outside GitHub ([#64](https://github.com/xSAVIKx/cloud-cache-action/issues/64)) ([d3413da](https://github.com/xSAVIKx/cloud-cache-action/commit/d3413da53fb3f11d1750a7f42ed53fb1884a5bf4))
* one boolean grammar for the CLI, and help and docs that match the code ([#65](https://github.com/xSAVIKx/cloud-cache-action/issues/65)) ([56dc13a](https://github.com/xSAVIKx/cloud-cache-action/commit/56dc13a10356adf9db1303671671d6923de93103))
* show the real result in the job summary and the last log line, and redact secrets in error lines ([#72](https://github.com/xSAVIKx/cloud-cache-action/issues/72)) ([6e547c7](https://github.com/xSAVIKx/cloud-cache-action/commit/6e547c713d9f58ccd038abb6d898a5e1af6fcaf6))
* stay within the 10,000-part limit and the memory budget for large archives, and let CLOUD_CACHE_WORKSPACE set the Bitbucket workspace ([#71](https://github.com/xSAVIKx/cloud-cache-action/issues/71)) ([2312df2](https://github.com/xSAVIKx/cloud-cache-action/commit/2312df270efc489a3e18572494cefc2b1a688b0d))


### Performance

* read larger blocks in the file-mode upload, and use a smaller zstd window when memory is low ([#67](https://github.com/xSAVIKx/cloud-cache-action/issues/67)) ([36bbf14](https://github.com/xSAVIKx/cloud-cache-action/commit/36bbf14f1601b1cce4c716c1d6de0f0a863e7ad5))


### Dependencies

* bump the npm-dev group with 3 updates ([#83](https://github.com/xSAVIKx/cloud-cache-action/issues/83)) ([7e84872](https://github.com/xSAVIKx/cloud-cache-action/commit/7e848722fa40551f3238f88d009a8b51b607c378))
* bump the npm-runtime group with 2 updates ([#81](https://github.com/xSAVIKx/cloud-cache-action/issues/81)) ([55060ff](https://github.com/xSAVIKx/cloud-cache-action/commit/55060ff2744a8ac938df389ea17d91f0cecda165))
