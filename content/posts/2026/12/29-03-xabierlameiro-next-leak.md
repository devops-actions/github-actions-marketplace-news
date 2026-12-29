---
title: next-leak
date: 2026-12-29 03:56:33 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.38.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `next-leak` GitHub Action is designed to automatically monitor memory usage in self-hosted Next.js apps. It helps identify memory leaks by measuring memory consumption over time and attributing them to specific routes or dependencies within the application. The action can be used to scan a Next.js app for potential leaks, build it with output, measure specific routes, and fail CI jobs if a route exceeds a threshold. This tool is particularly useful for maintaining healthy server memory usage and detecting issues early in development and deployment cycles.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.38.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

The `next-leak` GitHub Action is designed to automatically monitor memory usage in self-hosted Next.js apps. It helps identify memory leaks by measuring memory consumption over time and attributing them to specific routes or dependencies within the application. The action can be used to scan a Next.js app for potential leaks, build it with output, measure specific routes, and fail CI jobs if a route exceeds a threshold. This tool is particularly useful for maintaining healthy server memory usage and detecting issues early in development and deployment cycles.

## What's Changed

## [0.38.6](https://github.com/xabierlameiro/next-leak/compare/v0.38.5...v0.38.6) (2026-12-28)


### Bug Fixes

* **bisect:** judge only the named route, and take v-prefixed versions ([#313](https://github.com/xabierlameiro/next-leak/issues/313)) ([4ccf0fb](https://github.com/xabierlameiro/next-leak/commit/4ccf0fba48d90e1a6d72653344071c271ca54099))
* **build:** keep attribution across volumes and see workers in narrow terminals ([#312](https://github.com/xabierlameiro/next-leak/issues/312)) ([cb432e7](https://github.com/xabierlameiro/next-leak/commit/cb432e720fe73c21e42a8fd82f8f0d785f6d53d9))
* copy the app into a bisect workspace that sits inside it ([#301](https://github.com/xabierlameiro/next-leak/issues/301)) ([cf46198](https://github.com/xabierlameiro/next-leak/commit/cf46198de551852e3effd276da099f830ac5745d))
* count external memory as retained in the rss pressure rule ([#305](https://github.com/xabierlameiro/next-leak/issues/305)) ([5f2a19d](https://github.com/xabierlameiro/next-leak/commit/5f2a19d95b3f80a53bf17aa5d2ce8caf805e1c41))
* give later passes the heap the first one needed ([#304](https://github.com/xabierlameiro/next-leak/issues/304)) ([a9e0d70](https://github.com/xabierlameiro/next-leak/commit/a9e0d70c750dad5f1de9a716c01c9595a6e5ca1a))
* keep a measured verdict when a later pass takes no measurement ([#303](https://github.com/xabierlameiro/next-leak/issues/303)) ([5e8110b](https://github.com/xabierlameiro/next-leak/commit/5e8110b63d44de4de00c2b262d3e1cccdd039926))
* keep two stores with alike entries as separate findings ([#309](https://github.com/xabierlameiro/next-leak/issues/309)) ([650b018](https://github.com/xabierlameiro/next-leak/commit/650b018bd2e7d0cb4e73a206d08d205faa30bf5a))
* look for paths when the app only answers with a redirect ([#306](https://github.com/xabierlameiro/next-leak/issues/306)) ([1790210](https://github.com/xabierlameiro/next-leak/commit/17902102c28274d91ba675c6d09900b38528f60f))
* report how a route was loaded, and clean up what a run leaves behind ([#314](https://github.com/xabierlameiro/next-leak/issues/314)) ([699c1c6](https://github.com/xabierlameiro/next-leak/commit/699c1c6668c002863b300aa349677ef4fa2282bb))
* request dev routes under the base path and attribute merged modules ([#315](https://github.com/xabierlameiro/next-leak/issues/315)) ([21f7abc](https://github.com/xabierlameiro/next-leak/commit/21f7abcf8ba99648d7f46b781f1278e65b5736f1))
* request the right paths under a base path, i18n and encoded slugs ([#311](https://github.com/xabierlameiro/next-leak/issues/311)) ([ad96730](https://github.com/xabierlameiro/next-leak/commit/ad96730cb36b0f2cfb267c22b1405e3727ee4133))
* say a build ran out of heap when it did so before any worker ([#308](https://github.com/xabierlameiro/next-leak/issues/308)) ([2e99965](https://github.com/xabierlameiro/next-leak/commit/2e999652b58ddad7a26bfbd68b442b62e4dd0d70))
* **scan:** cite a real case for module-collection-only-added ([#298](https://github.com/xabierlameiro/next-leak/issues/298)) ([9ddebe3](https://github.com/xabierlameiro/next-leak/commit/9ddebe3e0a465fba7c6a88baf695fd5a4b3bffc4))
* **scan:** fix missed files, wrong routes and matches that never reach the server ([#310](https://github.com/xabierlameiro/next-leak/issues/310)) ([59fd1f5](https://github.com/xabierlameiro/next-leak/commit/59fd1f55de43b5c6ed73dd5756902155b2c196c8))
* **scan:** read dist, build and out folders that hold app code ([#307](https://github.com/xabierlameiro/next-leak/issues/307)) ([5a77c1c](https://github.com/xabierlameiro/next-leak/commit/5a77c1c164e8c62dcd29e4f5ba3903b6376ee60a))
* vary the path of abandoned requests ([#300](https://github.com/xabierlameiro/next-leak/issues/300)) ([e71ea10](https://github.com/xabierlameiro/next-leak/commit/e71ea1021b8bdcad52f0292a60b016559c947560))
