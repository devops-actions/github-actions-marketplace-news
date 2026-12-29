---
title: Image build with retry
date: 2026-12-29 17:11:42 +00:00
tags:
  - its-me
  - GitHub Actions
draft: false
repo: https://github.com/its-me/action.image.build
marketplace: https://github.com/marketplace/actions/image-build-with-retry
version: v0.3.3
dependentsNumber: "10"
actionType: Composite
actionSummary: |
  This GitHub Action automates the build and deployment of container images using Buildx and QEMU. It addresses common issues related to image building by retrying failed operations and handling multi-platform builds with digest uploads. The action supports digest mode, tags mode, load mode, and working without a Buildx builder, making it versatile for various use cases in CI/CD pipelines.
---


Version updated for **https://github.com/its-me/action.image.build** to version **v0.3.3**.

- This action is used across all versions by **10** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/image-build-with-retry) to find the latest changes.

## Action Summary

This GitHub Action automates the build and deployment of container images using Buildx and QEMU. It addresses common issues related to image building by retrying failed operations and handling multi-platform builds with digest uploads. The action supports digest mode, tags mode, load mode, and working without a Buildx builder, making it versatile for various use cases in CI/CD pipelines.

## What's Changed

Retry a failed digest artifact upload once, after the same `retry-delay` as a failed login or build.
