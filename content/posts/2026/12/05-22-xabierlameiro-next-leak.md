---
title: next-leak
date: 2026-12-05 22:18:11 +00:00
tags:
  - xabierlameiro
  - GitHub Actions
draft: false
repo: https://github.com/xabierlameiro/next-leak
marketplace: https://github.com/marketplace/actions/next-leak
version: v0.28.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action checks for memory leaks in Next.js applications. It automates the process of identifying and analyzing heap allocations to determine which routes are causing memory growth. The action is particularly useful for developers to quickly identify and fix performance issues related to memory usage, especially those that may lead to Out-Of-Memory (OOM) errors.
---


Version updated for **https://github.com/xabierlameiro/next-leak** to version **v0.28.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/next-leak) to find the latest changes.

## Action Summary

This GitHub Action checks for memory leaks in Next.js applications. It automates the process of identifying and analyzing heap allocations to determine which routes are causing memory growth. The action is particularly useful for developers to quickly identify and fix performance issues related to memory usage, especially those that may lead to Out-Of-Memory (OOM) errors.

## What's Changed

## [0.28.2](https://github.com/xabierlameiro/next-leak/compare/v0.28.1...v0.28.2) (2026-12-05)


### Bug Fixes

* skip routes that redirect while rendering, and name uncleared performance entries ([#184](https://github.com/xabierlameiro/next-leak/issues/184)) ([4cd8ce9](https://github.com/xabierlameiro/next-leak/commit/4cd8ce9e4132cb82cfdce3969bde55ea8f06411e))
