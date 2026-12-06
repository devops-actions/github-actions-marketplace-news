---
title: Firn Nix Binary Cache
date: 2026-12-06 22:39:44 +00:00
tags:
  - so1ve
  - GitHub Actions
draft: false
repo: https://github.com/so1ve/firn
marketplace: https://github.com/marketplace/actions/firn-nix-binary-cache
version: v1.3.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  Firn is a Nix binary cache index that stores path metadata and signatures in GHCR. It automates the process of deploying to Cloudflare Workers with isolated PR overlays and keyless GitHub Actions OIDC uploads, providing a live caching service at [cache.so1ve.dev]. The action supports automatic deployment from forks or using a one-click deploy option through Cloudflare Workers Builds.
---


Version updated for **https://github.com/so1ve/firn** to version **v1.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/firn-nix-binary-cache) to find the latest changes.

## Action Summary

Firn is a Nix binary cache index that stores path metadata and signatures in GHCR. It automates the process of deploying to Cloudflare Workers with isolated PR overlays and keyless GitHub Actions OIDC uploads, providing a live caching service at [cache.so1ve.dev]. The action supports automatic deployment from forks or using a one-click deploy option through Cloudflare Workers Builds.

## What's Changed

### &nbsp;&nbsp;&nbsp;🐞 Bug Fixes

- **db**: Prevent scope index from hijacking getBlobForDownload &nbsp;-&nbsp; by @so1ve [<samp>(bd64f)</samp>](https://github.com/so1ve/firn/commit/bd64f51)

##### &nbsp;&nbsp;&nbsp;&nbsp;[View changes on GitHub](https://github.com/so1ve/firn/compare/v1.3.0...v1.3.1)
