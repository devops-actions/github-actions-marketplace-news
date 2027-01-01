---
title: Cache APT Packages
date: 2027-01-01 09:36:36 +00:00
tags:
  - awalsh128
  - GitHub Actions
draft: false
repo: https://github.com/awalsh128/cache-apt-pkgs-action
marketplace: https://github.com/marketplace/actions/cache-apt-packages
version: v2.1.1
dependentsNumber: "10,249"
actionType: Composite
actionSummary: |
  This GitHub Action caches APT packages between workflow runs, allowing subsequent runs to restore the cached packages instead of reinstalling them from scratch. It is built on `@actions/cache` and `ts-apt`, providing a fast cache hit mechanism, caching dependencies as well, and keeping one cache per package list, version label, and architecture. The action reports exact installed versions and uploads logs and manifests as an artifact when debugging or the run fails.
---


Version updated for **https://github.com/awalsh128/cache-apt-pkgs-action** to version **v2.1.1**.

- This action is used across all versions by **10,249** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cache-apt-packages) to find the latest changes.

## Action Summary

This GitHub Action caches APT packages between workflow runs, allowing subsequent runs to restore the cached packages instead of reinstalling them from scratch. It is built on `@actions/cache` and `ts-apt`, providing a fast cache hit mechanism, caching dependencies as well, and keeping one cache per package list, version label, and architecture. The action reports exact installed versions and uploads logs and manifests as an artifact when debugging or the run fails.

## What's Changed

## [2.1.1](https://github.com/awalsh128/cache-apt-pkgs-action/compare/v2.1.0...v2.1.1) (2026-12-31)


### Bug Fixes

* keep a package that follows a pinned version ([#370](https://github.com/awalsh128/cache-apt-pkgs-action/issues/370)) ([8e270a8](https://github.com/awalsh128/cache-apt-pkgs-action/commit/8e270a83558a6efa99a16d7cc2c394a1d1540ed2)) by [@awalsh128](https://github.com/awalsh128)
* restore the empty directories a package ships ([#373](https://github.com/awalsh128/cache-apt-pkgs-action/issues/373)) ([4f59a9a](https://github.com/awalsh128/cache-apt-pkgs-action/commit/4f59a9ac8db73fea61db570dea01935dfdc2fe28)), closes [#367](https://github.com/awalsh128/cache-apt-pkgs-action/issues/367) by [@awalsh128](https://github.com/awalsh128)
* **triggers:** disable command timeout for restore triggers ([#372](https://github.com/awalsh128/cache-apt-pkgs-action/issues/372)) ([6630d4d](https://github.com/awalsh128/cache-apt-pkgs-action/commit/6630d4d006dba06cef4869989d94f5b77b7a4ae4)) by [@BalderSKY](https://github.com/BalderSKY)

