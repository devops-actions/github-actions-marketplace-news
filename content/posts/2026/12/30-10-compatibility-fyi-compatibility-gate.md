---
title: compatibility.fyi Renovate Gate
date: 2026-12-30 10:40:03 +00:00
tags:
  - compatibility-fyi
  - GitHub Actions
draft: false
repo: https://github.com/compatibility-fyi/compatibility-gate
marketplace: https://github.com/marketplace/actions/compatibility-fyi-renovate-gate
version: v1.3.15
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action prevents Renovate from opening dependency pull requests or merge requests until the proposed repository state passes checks against source-backed compatibility.fyi metadata. It provides a configuration file that specifies which gates to apply and which files or resources should be checked. The action reads declared YAML values, calls the public compatibility API, and reports a CI status based on the results of these checks.
---


Version updated for **https://github.com/compatibility-fyi/compatibility-gate** to version **v1.3.15**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/compatibility-fyi-renovate-gate) to find the latest changes.

## Action Summary

This GitHub Action prevents Renovate from opening dependency pull requests or merge requests until the proposed repository state passes checks against source-backed compatibility.fyi metadata. It provides a configuration file that specifies which gates to apply and which files or resources should be checked. The action reads declared YAML values, calls the public compatibility API, and reports a CI status based on the results of these checks.

## What's Changed

The GitHub Action and CLI now bundle minimatch 11.0.31. This fixes excessive CPU use when compiling long glob patterns ([GHSA-j45f-28x4-x885](https://github.com/isaacs/minimatch/security/advisories/GHSA-j45f-28x4-x885)). Existing selector configurations continue to work unchanged.

[Full changelog](https://github.com/compatibility-fyi/compatibility-gate/compare/v1.3.14...v1.3.15)
