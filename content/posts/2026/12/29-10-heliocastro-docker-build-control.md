---
title: Docker Build Control
date: 2026-12-29 10:50:52 +00:00
tags:
  - heliocastro
  - GitHub Actions
draft: false
repo: https://github.com/heliocastro/docker-build-control
marketplace: https://github.com/marketplace/actions/docker-build-control
version: v6.1
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  This GitHub Action automates the management and building of Docker images, ensuring that only necessary intermediate layers are rebuilt based on changes. It uses a hash-based mechanism to track image versions and skips unnecessary builds by checking if an existing version already exists in the registry. The action supports connecting multiple Dockerfiles together and can build for different platforms.
---


Version updated for **https://github.com/heliocastro/docker-build-control** to version **v6.1**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/docker-build-control) to find the latest changes.

## Action Summary

This GitHub Action automates the management and building of Docker images, ensuring that only necessary intermediate layers are rebuilt based on changes. It uses a hash-based mechanism to track image versions and skips unnecessary builds by checking if an existing version already exists in the registry. The action supports connecting multiple Dockerfiles together and can build for different platforms.

## What's Changed

- chore: Update docker-buildx-action (b92a861)
- feat: Update actions (923d1cf)
- feat: Add provenance and SBOM's generation (944a045)
- chore: Add code-workspace (d451664)
- chore: Update actions (9a48aec)
- fix: Workaround for buildkit intermitengt issue (4eb4f96)
- feat(qemu): Setup multiplatform image (d4b3315)
- feat(images): Add custom image naming capability (1237257)
- feat(version): Modify output to provide correct version (9b2d5ba)
- feat(docker): Load image is event is pull_request (8cbf3f6)
