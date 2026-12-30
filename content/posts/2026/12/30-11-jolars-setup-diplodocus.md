---
title: Setup Diplodocus
date: 2026-12-30 11:24:33 +00:00
tags:
  - jolars
  - GitHub Actions
draft: false
repo: https://github.com/jolars/setup-diplodocus
marketplace: https://github.com/marketplace/actions/setup-diplodocus
version: v1.13.0
dependentsNumber: "5"
actionType: Composite
actionSummary: |
  This GitHub Action, `setup-diplodocus`, automates the setup of Diplodocus, a tool for generating documentation from code. It downloads and installs prebuilt releases, verifies their checksums, and caches the binary to save time on subsequent runs. The action supports various platforms and versions, allowing users to specify which version of Diplodocus they want to use. Users can also run Diplodocus in the project's Python environment for extracting APIs or running doctests. The action provides outputs for the installed version and whether it was restored from cache.
---


Version updated for **https://github.com/jolars/setup-diplodocus** to version **v1.13.0**.

- This action is used across all versions by **5** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-diplodocus) to find the latest changes.

## Action Summary

This GitHub Action, `setup-diplodocus`, automates the setup of Diplodocus, a tool for generating documentation from code. It downloads and installs prebuilt releases, verifies their checksums, and caches the binary to save time on subsequent runs. The action supports various platforms and versions, allowing users to specify which version of Diplodocus they want to use. Users can also run Diplodocus in the project's Python environment for extracting APIs or running doctests. The action provides outputs for the installed version and whether it was restored from cache.

## What's Changed

### Features

- update default diplodocus cli to v0.24.0 (#29) ([`5498733`](https://github.com/jolars/setup-diplodocus/commit/549873348a60f8f743fb174aa9b7282827dd19ca))
