---
title: Setup zz Store Cache
date: 2026-12-07 14:13:37 +00:00
tags:
  - zz-pkg
  - GitHub Actions
draft: false
repo: https://github.com/zz-pkg/action-cache
marketplace: https://github.com/marketplace/actions/setup-zz-store-cache
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action caches the `zz` package store between workflow runs, restoring it at the start of each job and saving the updated store back to GitHub Cache when the job finishes. It helps manage dependencies efficiently by avoiding reinstallation during consecutive runs if no changes have occurred. The action supports customizing the store path and key prefix, and provides an option to run `zz install` automatically after cache restoration.
---


Version updated for **https://github.com/zz-pkg/action-cache** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-zz-store-cache) to find the latest changes.

## Action Summary

This GitHub Action caches the `zz` package store between workflow runs, restoring it at the start of each job and saving the updated store back to GitHub Cache when the job finishes. It helps manage dependencies efficiently by avoiding reinstallation during consecutive runs if no changes have occurred. The action supports customizing the store path and key prefix, and provides an option to run `zz install` automatically after cache restoration.

## What's Changed

**Full Changelog**: https://github.com/zz-pkg/action-cache/commits/v1
