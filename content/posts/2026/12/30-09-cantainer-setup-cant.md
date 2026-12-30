---
title: Setup Cantainer
date: 2026-12-30 09:58:23 +00:00
tags:
  - cantainer
  - GitHub Actions
draft: false
repo: https://github.com/cantainer/setup-cant
marketplace: https://github.com/marketplace/actions/setup-cantainer
version: v0.0.63
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs Cantainer's `cant` and `canx` tools in a job, allowing them to run as sandboxed capsules that have limited access to the host environment, tokens, SSH keys, and network resources. It ensures that only authorized cants can be executed on the runner and verifies the integrity of the downloaded binaries before installation.
---


Version updated for **https://github.com/cantainer/setup-cant** to version **v0.0.63**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-cantainer) to find the latest changes.

## Action Summary

This GitHub Action installs Cantainer's `cant` and `canx` tools in a job, allowing them to run as sandboxed capsules that have limited access to the host environment, tokens, SSH keys, and network resources. It ensures that only authorized cants can be executed on the runner and verifies the integrity of the downloaded binaries before installation.

## What's Changed

Installs [Cantainer v0.0.63](https://github.com/cantainer/cantainer/releases/tag/v0.0.63) by default. Use `cantainer/setup-cant@v0` to follow every release, or `@v0.0.63` to stay on this one.
