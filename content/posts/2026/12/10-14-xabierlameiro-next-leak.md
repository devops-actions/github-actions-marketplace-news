---
title: next-leak
date: 2026-12-10 14:41:15 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.34.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  next-leak is an open-source tool that automatically detects memory leaks in Next.js applications by capturing heap snapshots during runtime and analyzing them to identify memory growth over time. It helps developers quickly determine if their application is actually leaking memory, where the leak originates from, and provides detailed reports with evidence for further investigation. The action automates this process, making it easy to monitor and debug potential issues in Next.js applications.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.34.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

next-leak is an open-source tool that automatically detects memory leaks in Next.js applications by capturing heap snapshots during runtime and analyzing them to identify memory growth over time. It helps developers quickly determine if their application is actually leaking memory, where the leak originates from, and provides detailed reports with evidence for further investigation. The action automates this process, making it easy to monitor and debug potential issues in Next.js applications.

## What's Changed

## [0.34.0](https://github.com/xabierlameiro/next-leak/compare/v0.33.2...v0.34.0) (2026-12-10)


### ⚠ BREAKING CHANGES

* give --quick and --ci runs a 30 minute budget and measure routes in order of value ([#237](https://github.com/xabierlameiro/next-leak/issues/237))

### Features

* classify how each route renders and order routes by where a leak is likeliest ([#234](https://github.com/xabierlameiro/next-leak/issues/234)) ([3d6e6bd](https://github.com/xabierlameiro/next-leak/commit/3d6e6bd3cdb77d8c9573dbe680de0e40640e647b))
* find paths for a dynamic route from other routes, links, the sitemap and redirects ([#236](https://github.com/xabierlameiro/next-leak/issues/236)) ([2d01ab6](https://github.com/xabierlameiro/next-leak/commit/2d01ab644312d3de2f0ba9dbe7f9ded044bd3e66))
* give --quick and --ci runs a 30 minute budget and measure routes in order of value ([#237](https://github.com/xabierlameiro/next-leak/issues/237)) ([8ede346](https://github.com/xabierlameiro/next-leak/commit/8ede346b9a84d45ca7c005ca29a89101c8abdf09))
* measure dynamic routes at paths the running app shows when no config names them ([#241](https://github.com/xabierlameiro/next-leak/issues/241)) ([83dc6f4](https://github.com/xabierlameiro/next-leak/commit/83dc6f495a20a87f15fe766b2a3694091b61ece4))
* probe every route once before measuring and stop with one cause when none answers ([#235](https://github.com/xabierlameiro/next-leak/issues/235)) ([a31a3b1](https://github.com/xabierlameiro/next-leak/commit/a31a3b1fe299f870ed5c213c618dae327d0a7087))
* **report:** report routes a run did not select and keep them out of comparisons ([#233](https://github.com/xabierlameiro/next-leak/issues/233)) ([fe39264](https://github.com/xabierlameiro/next-leak/commit/fe392644e76b4c6b4a4b6e6d6b4f48e121b86139))
* under a time budget give every route its first pass before any repetition ([#238](https://github.com/xabierlameiro/next-leak/issues/238)) ([7cd1798](https://github.com/xabierlameiro/next-leak/commit/7cd1798f8f1b948b547d9494a536b62fcac73b54))


### Bug Fixes

* hold the larger-heap pass of a route to the time budget like any first pass ([#247](https://github.com/xabierlameiro/next-leak/issues/247)) ([3e817de](https://github.com/xabierlameiro/next-leak/commit/3e817defb7b0406fc35ba8f9d1f7c12eb3fb8097))
* **load:** say the status and body a failing route answered instead of blaming the route ([#231](https://github.com/xabierlameiro/next-leak/issues/231)) ([43c15bc](https://github.com/xabierlameiro/next-leak/commit/43c15bce992d8506457dd3720e550310f9b118d6))
* **load:** start a slow revalidation-driven route at 10 connections and say why its load timed out ([#242](https://github.com/xabierlameiro/next-leak/issues/242)) ([1907d2e](https://github.com/xabierlameiro/next-leak/commit/1907d2e5f2c2de42e2c84149b38ffb276afc8d65))
* measure one static page per router first and keep first passes ahead of repetitions ([#246](https://github.com/xabierlameiro/next-leak/issues/246)) ([399124d](https://github.com/xabierlameiro/next-leak/commit/399124ddb3b10d8e52135e0a06cbab8986c1e37c))
* **preflight:** group redirects by destination and keep the report short when no route answers ([#240](https://github.com/xabierlameiro/next-leak/issues/240)) ([31813fd](https://github.com/xabierlameiro/next-leak/commit/31813fd7d4299258d643f9a9c75a5832da8e136d))
* quote the server error behind a failed render instead of only its digest ([#252](https://github.com/xabierlameiro/next-leak/issues/252)) ([276fe06](https://github.com/xabierlameiro/next-leak/commit/276fe0668262a2e326d84c4dfcc498f95713e94c))
* under a time budget measure a slow route after the others, not instead of them ([#245](https://github.com/xabierlameiro/next-leak/issues/245)) ([91a67dc](https://github.com/xabierlameiro/next-leak/commit/91a67dc8e24be01de47a597fe3a71f1f8fe08fba))
* word below-threshold growth, bare catch-alls, interrupts and heap-capped baselines ([#243](https://github.com/xabierlameiro/next-leak/issues/243)) ([d425c96](https://github.com/xabierlameiro/next-leak/commit/d425c96219134650028f7fff43e6e83df6733c6c))
