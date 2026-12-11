---
title: Floating Version Tags
date: 2026-12-11 07:06:02 +00:00
tags:
  - simbo-actions
  - GitHub Actions
draft: false
repo: https://github.com/simbo-actions/floating-version-tags
marketplace: https://github.com/marketplace/actions/floating-version-tags
version: v1.0.9
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Floating Version Tags GitHub Action automates the process of moving floating version tags like `v1` to releases, ensuring they are always point to stable versions and never move backward or forward by prereleases. This helps prevent errors in workflows that use these tags. The action validates tags, resolves commit references, lists stable version tags, and updates or creates tags as needed while maintaining clear rules for tag movement. It supports major, minor, latest, annotated, and prefix-based floating tags.
---


Version updated for **https://github.com/simbo-actions/floating-version-tags** to version **v1.0.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/floating-version-tags) to find the latest changes.

## Action Summary

The Floating Version Tags GitHub Action automates the process of moving floating version tags like `v1` to releases, ensuring they are always point to stable versions and never move backward or forward by prereleases. This helps prevent errors in workflows that use these tags. The action validates tags, resolves commit references, lists stable version tags, and updates or creates tags as needed while maintaining clear rules for tag movement. It supports major, minor, latest, annotated, and prefix-based floating tags.

## What's Changed


### Patch Changes

- 841d8e9: Update dependencies.

  - `@simbo/github-actions-utils` ^1.2.1
  - Indirect dependencies in the lockfile, among them `undici` 6.29.2 with fixes
    for four security vulnerabilities.


