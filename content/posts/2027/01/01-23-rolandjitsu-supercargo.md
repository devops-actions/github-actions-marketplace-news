---
title: "Supercargo Build Planner"
date: 2027-01-01 23:49:21 +00:00
tags:
  - "rolandjitsu"
  - GitHub Actions
draft: false
repo: "https://github.com/rolandjitsu/supercargo"
marketplace: "https://github.com/marketplace/actions/supercargo-build-planner"
version: "v0.1.8"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Supercargo automates the process of building Docker images only when necessary by analyzing Rust or Python projects. It uses Cargo metadata to determine which dependencies have changed and rebuilds the relevant Dockerfiles accordingly, optimizing CI builds by minimizing unnecessary image builds. The action supports two strategies: diff for pull requests and hash for main branches, with mechanisms to prevent redundant builds and skip unused tags in the registry."
---


Version updated for **https://github.com/rolandjitsu/supercargo** to version **v0.1.8**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/supercargo-build-planner) to find the latest changes.

## Action Summary

Supercargo automates the process of building Docker images only when necessary by analyzing Rust or Python projects. It uses Cargo metadata to determine which dependencies have changed and rebuilds the relevant Dockerfiles accordingly, optimizing CI builds by minimizing unnecessary image builds. The action supports two strategies: diff for pull requests and hash for main branches, with mechanisms to prevent redundant builds and skip unused tags in the registry.

## What's Changed

## Features

- support python monorepos via uv
