---
title: Supercargo Build Planner
date: 2026-12-07 14:30:10 +00:00
tags:
  - rolandjitsu
  - GitHub Actions
draft: false
repo: https://github.com/rolandjitsu/supercargo
marketplace: https://github.com/marketplace/actions/supercargo-build-planner
version: v0.1.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Supercargo is a GitHub Action that automates Docker image builds in Rust monorepos by analyzing changes in crate dependencies and file content, rather than rebuilding every image. It supports two strategies: `diff` (builds only changed images) and `hash` (uses a deterministic hash to skip unnecessary rebuilds). The action optimizes build plans based on Cargo.lock resolution and workspace configuration, reducing the number of image builds needed.
---


Version updated for **https://github.com/rolandjitsu/supercargo** to version **v0.1.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercargo-build-planner) to find the latest changes.

## Action Summary

Supercargo is a GitHub Action that automates Docker image builds in Rust monorepos by analyzing changes in crate dependencies and file content, rather than rebuilding every image. It supports two strategies: `diff` (builds only changed images) and `hash` (uses a deterministic hash to skip unnecessary rebuilds). The action optimizes build plans based on Cargo.lock resolution and workspace configuration, reducing the number of image builds needed.

## What's Changed

## Fixes

- download the checksum asset the release ships
