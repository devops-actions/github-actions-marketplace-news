---
title: Set up PS5 payload toolchain
date: 2026-12-31 10:01:11 +00:00
tags:
  - igorwojda
  - GitHub Actions
draft: false
repo: https://github.com/igorwojda/gha-ps5-payload-dev-toolchain
marketplace: https://github.com/marketplace/actions/set-up-ps5-payload-toolchain
version: v1.0.7
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action sets up the PS5 payload SDK and its dependencies in the versions specified by the project's `ps5-payload-dev-toolchain.properties` file. It caches these dependencies between runs, allowing for faster future installations. The action logs when a preinstalled version is used instead of caching, and it provides environment variables for the SDK path and paths to LLVM tools and libraries.
---


Version updated for **https://github.com/igorwojda/gha-ps5-payload-dev-toolchain** to version **v1.0.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-ps5-payload-toolchain) to find the latest changes.

## Action Summary

This GitHub Action sets up the PS5 payload SDK and its dependencies in the versions specified by the project's `ps5-payload-dev-toolchain.properties` file. It caches these dependencies between runs, allowing for faster future installations. The action logs when a preinstalled version is used instead of caching, and it provides environment variables for the SDK path and paths to LLVM tools and libraries.

## What's Changed

## What's Changed
* Document releases from dev and the stable main branch by @igorwojda in https://github.com/igorwojda/gha-ps5-payload-dev-toolchain/pull/8


**Full Changelog**: https://github.com/igorwojda/gha-ps5-payload-dev-toolchain/compare/v1.0.6...v1.0.7
