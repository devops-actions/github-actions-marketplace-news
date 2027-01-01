---
title: next-leak
date: 2027-01-01 09:58:23 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.39.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, `next-leak`, automates memory leak detection in self-hosted Next.js applications by capturing heap snapshots and analyzing them to identify potential memory leaks. It helps developers pinpoint the source code responsible for unexpected memory growth or spikes, making it easier to address performance issues before they cause application failures or crashes due to OOMKilled errors. The action is particularly useful for monitoring and debugging memory usage in Next.js applications running on cloud environments where direct access to logs might be limited.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.39.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

This GitHub Action, `next-leak`, automates memory leak detection in self-hosted Next.js applications by capturing heap snapshots and analyzing them to identify potential memory leaks. It helps developers pinpoint the source code responsible for unexpected memory growth or spikes, making it easier to address performance issues before they cause application failures or crashes due to OOMKilled errors. The action is particularly useful for monitoring and debugging memory usage in Next.js applications running on cloud environments where direct access to logs might be limited.

## What's Changed

## [0.39.0](https://github.com/xabierlameiro/next-leak/compare/v0.38.7...v0.39.0) (2026-12-31)


### Features

* **scan:** report DOMPurify on jsdom 27 and 28, and Sentry local variables ([#318](https://github.com/xabierlameiro/next-leak/issues/318)) ([643f420](https://github.com/xabierlameiro/next-leak/commit/643f420cd780d740cd88c327cffdcd2f3b963ffe))


### Bug Fixes

* say when RSS grows by itself on an inconclusive route ([#320](https://github.com/xabierlameiro/next-leak/issues/320)) ([671873e](https://github.com/xabierlameiro/next-leak/commit/671873e21b328ff2c31c3deb07fbc0a719778c81))
