---
title: "Setup Cantainer"
date: 2027-01-01 23:38:32 +00:00
tags:
  - "cantainer"
  - GitHub Actions
draft: false
repo: "https://github.com/cantainer/setup-cant"
marketplace: "https://github.com/marketplace/actions/setup-cantainer"
version: "v0.0.69"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action installs the Cantainer `cant` and `canx` tools in a CI job to run tasks as sandboxed capsules, ensuring that they have limited access to the host environment. It supports both Debian-based runners with root privileges and macOS runners using static binaries. The action verifies downloads by checking their SHA256 checksums against Cantainer's package key."
---


Version updated for **https://github.com/cantainer/setup-cant** to version **v0.0.69**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-cantainer) to find the latest changes.

## Action Summary

This GitHub Action installs the Cantainer `cant` and `canx` tools in a CI job to run tasks as sandboxed capsules, ensuring that they have limited access to the host environment. It supports both Debian-based runners with root privileges and macOS runners using static binaries. The action verifies downloads by checking their SHA256 checksums against Cantainer's package key.

## What's Changed

Installs [Cantainer v0.0.69](https://github.com/cantainer/cantainer/releases/tag/v0.0.69) by default. Use `cantainer/setup-cant@v0` to follow every release, or `@v0.0.69` to stay on this one.
