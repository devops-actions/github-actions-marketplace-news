---
title: next-leak
date: 2026-12-07 06:47:38 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.29.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, next-leak, is designed to monitor and detect memory leaks in Next.js applications. It analyzes the heap usage of routes within a Next.js app, identifying potential leaks by measuring memory growth and identifying retaining objects and their chains. The action helps developers identify and resolve issues related to memory management in their applications, ensuring better performance and stability.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.29.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

This GitHub Action, next-leak, is designed to monitor and detect memory leaks in Next.js applications. It analyzes the heap usage of routes within a Next.js app, identifying potential leaks by measuring memory growth and identifying retaining objects and their chains. The action helps developers identify and resolve issues related to memory management in their applications, ensuring better performance and stability.

## What's Changed

## [0.29.0](https://github.com/xabierlameiro/next-leak/compare/v0.28.2...v0.29.0) (2026-12-06)


### Features

* measure a route again with a larger heap when its baseline left no room ([#187](https://github.com/xabierlameiro/next-leak/issues/187)) ([510f8e6](https://github.com/xabierlameiro/next-leak/commit/510f8e6e1e2008db163e5e8a9e739690f0e5bb88))


### Bug Fixes

* read peak pressure against the heap limit the route was measured under ([#189](https://github.com/xabierlameiro/next-leak/issues/189)) ([f5f8310](https://github.com/xabierlameiro/next-leak/commit/f5f8310cac99773bd018f13b529958f63ce8c4b9))
