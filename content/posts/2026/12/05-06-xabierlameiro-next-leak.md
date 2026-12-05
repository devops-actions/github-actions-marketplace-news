---
title: next-leak
date: 2026-12-05 06:35:40 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.28.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, next-leak, automates the detection of memory leaks in Next.js applications by monitoring heap usage over time. It helps identify problematic routes and objects that are responsible for increasing heap size over multiple requests, providing insights into potential issues with middleware or data retention. This action is particularly useful for verifying memory leaks against real Next.js issues, not synthetic fixtures, ensuring reliability in detecting genuine memory leak problems.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.28.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

This GitHub Action, next-leak, automates the detection of memory leaks in Next.js applications by monitoring heap usage over time. It helps identify problematic routes and objects that are responsible for increasing heap size over multiple requests, providing insights into potential issues with middleware or data retention. This action is particularly useful for verifying memory leaks against real Next.js issues, not synthetic fixtures, ensuring reliability in detecting genuine memory leak problems.

## What's Changed

## [0.28.1](https://github.com/xabierlameiro/next-leak/compare/v0.28.0...v0.28.1) (2026-12-04)


### Bug Fixes

* drop unused snapshots after each route and stop before the disk fills ([#182](https://github.com/xabierlameiro/next-leak/issues/182)) ([587807e](https://github.com/xabierlameiro/next-leak/commit/587807e5cd9b254c295ded54afaec8b91fd7df3d))
