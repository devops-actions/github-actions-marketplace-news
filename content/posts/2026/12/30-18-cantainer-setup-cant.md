---
title: Setup Cantainer
date: 2026-12-30 18:58:01 +00:00
tags:
  - cantainer
  - GitHub Actions
draft: false
repo: https://github.com/cantainer/setup-cant
marketplace: https://github.com/marketplace/actions/setup-cantainer
version: v0.0.64
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs the Cantainer tools `cant` and `canx` in a job, allowing each run to execute as a sandboxed capsule with limited access to resources. It helps automate tasks by running commands within restricted environments that cannot interact with the host system directly. The action ensures compatibility across different runner environments and provides detailed verification of the downloaded binaries before installation.
---


Version updated for **https://github.com/cantainer/setup-cant** to version **v0.0.64**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-cantainer) to find the latest changes.

## Action Summary

This GitHub Action installs the Cantainer tools `cant` and `canx` in a job, allowing each run to execute as a sandboxed capsule with limited access to resources. It helps automate tasks by running commands within restricted environments that cannot interact with the host system directly. The action ensures compatibility across different runner environments and provides detailed verification of the downloaded binaries before installation.

## What's Changed

Installs [Cantainer v0.0.64](https://github.com/cantainer/cantainer/releases/tag/v0.0.64) by default. Use `cantainer/setup-cant@v0` to follow every release, or `@v0.0.64` to stay on this one.
