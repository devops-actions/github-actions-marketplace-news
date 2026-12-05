---
title: Firn Nix Binary Cache
date: 2026-12-05 22:27:23 +00:00
tags:
  - so1ve
  - GitHub Actions
draft: false
repo: https://github.com/so1ve/firn
marketplace: https://github.com/marketplace/actions/firn-nix-binary-cache
version: v1.3.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  Firn is an Nix binary cache index optimized for GitHub Actions CI/CD pipelines. It stores only path metadata and signatures in GHCR while compressing NAR blobs directly via 302 redirects. The action automates the process of uploading binary cache entries securely using OIDC, ensuring isolation between PR overlays and maintaining a closure-safe garbage collection policy with customizable TTLs for main entries.
---


Version updated for **https://github.com/so1ve/firn** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/firn-nix-binary-cache) to find the latest changes.

## Action Summary

Firn is an Nix binary cache index optimized for GitHub Actions CI/CD pipelines. It stores only path metadata and signatures in GHCR while compressing NAR blobs directly via 302 redirects. The action automates the process of uploading binary cache entries securely using OIDC, ensuring isolation between PR overlays and maintaining a closure-safe garbage collection policy with customizable TTLs for main entries.

## What's Changed

### &nbsp;&nbsp;&nbsp;🚀 Features

- **cli**: Add --exclude-fods flag to firn push &nbsp;-&nbsp; by @so1ve [<samp>(e0e92)</samp>](https://github.com/so1ve/firn/commit/e0e9227)
- **deploy**: Layer wrangler config and add Worker deploy and upstream sync workflows &nbsp;-&nbsp; by @so1ve [<samp>(86b61)</samp>](https://github.com/so1ve/firn/commit/86b61f6)
- **server**: Support per-repository GHCR package overrides via repo_packages &nbsp;-&nbsp; by @so1ve [<samp>(47b95)</samp>](https://github.com/so1ve/firn/commit/47b95d3)

### &nbsp;&nbsp;&nbsp;🐞 Bug Fixes

- **cli**: Stream chunked OCI blob uploads and commit in dependency order &nbsp;-&nbsp; by @so1ve [<samp>(6d921)</samp>](https://github.com/so1ve/firn/commit/6d9215c)
- **oci**: Cap default upload chunks at 4 MiB and shrink adaptively on oversized PATCH &nbsp;-&nbsp; by @so1ve [<samp>(0e73f)</samp>](https://github.com/so1ve/firn/commit/0e73fc0)
- **server**: Handle D1 overload with 429, read sessions, and 200 narinfo caching &nbsp;-&nbsp; by @so1ve [<samp>(40cd4)</samp>](https://github.com/so1ve/firn/commit/40cd4c9)

### &nbsp;&nbsp;&nbsp;🏎 Performance

- **db**:
  - Skip no-op D1 writes for unchanged blobs, pr_scopes, and empty PR eviction &nbsp;-&nbsp; by @so1ve [<samp>(cd3d7)</samp>](https://github.com/so1ve/firn/commit/cd3d7fd)
  - Drop redundant scope_hash and blob owner indexes &nbsp;-&nbsp; by @so1ve [<samp>(92397)</samp>](https://github.com/so1ve/firn/commit/92397bc)
  - Skip unchanged store_paths upserts and defer blob version caching &nbsp;-&nbsp; by @so1ve [<samp>(04975)</samp>](https://github.com/so1ve/firn/commit/0497525)
- **gc**:
  - Short-circuit stale main path scan and run Worker GC hourly &nbsp;-&nbsp; by @so1ve [<samp>(fe094)</samp>](https://github.com/so1ve/firn/commit/fe09416)
  - Eliminate full-table GC and dashboard scans &nbsp;-&nbsp; by @so1ve [<samp>(2865f)</samp>](https://github.com/so1ve/firn/commit/2865f46)

##### &nbsp;&nbsp;&nbsp;&nbsp;[View changes on GitHub](https://github.com/so1ve/firn/compare/v1.2.2...v1.3.0)
