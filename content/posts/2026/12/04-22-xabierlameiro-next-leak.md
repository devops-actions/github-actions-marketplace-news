---
title: next-leak
date: 2026-12-04 22:32:29 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.27.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The next-leak action is designed to identify memory leaks in Next.js applications. It automatically analyzes HTTP requests and routes to detect unexpected increases in heap and external memory usage, pinpointing the source of these leaks. This tool helps developers quickly identify and resolve issues related to memory management in their Next.js apps, ensuring efficient resource use and preventing potential out-of-memory errors.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.27.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

The next-leak action is designed to identify memory leaks in Next.js applications. It automatically analyzes HTTP requests and routes to detect unexpected increases in heap and external memory usage, pinpointing the source of these leaks. This tool helps developers quickly identify and resolve issues related to memory management in their Next.js apps, ensuring efficient resource use and preventing potential out-of-memory errors.

## What's Changed

## [0.27.0](https://github.com/xabierlameiro/next-leak/compare/v0.26.0...v0.27.0) (2026-12-04)


### Features

* measure a dynamic route on the paths the build prerendered ([#175](https://github.com/xabierlameiro/next-leak/issues/175)) ([8c57757](https://github.com/xabierlameiro/next-leak/commit/8c5775786f70504f94a8b708fb37be02470d7263))


### Bug Fixes

* request routes under basePath, and explain 400s and routes too slow for the load ([#179](https://github.com/xabierlameiro/next-leak/issues/179)) ([3138ae1](https://github.com/xabierlameiro/next-leak/commit/3138ae16d9cc60c1b60ca1edc9ec02feb08b0219))
* request trailingSlash apps with the slash, and skip paths prerendered as error pages ([#177](https://github.com/xabierlameiro/next-leak/issues/177)) ([afc4459](https://github.com/xabierlameiro/next-leak/commit/afc4459b3c22f04779ca8b1a1aff847c11054e7b))
* skip routes that want credentials or lack a GET handler, with the reason ([#178](https://github.com/xabierlameiro/next-leak/issues/178)) ([10aab7a](https://github.com/xabierlameiro/next-leak/commit/10aab7a65d3020a6a619ca9a31280f4de8e59a17))
