---
title: edgebudget — Cloudflare Workers Budget Gate
date: 2026-12-13 14:37:57 +00:00
tags:
  - xudukongju
  - GitHub Actions
draft: false
repo: https://github.com/xudukongju/edgebudget
marketplace: https://github.com/marketplace/actions/edgebudget-cloudflare-workers-budget-gate
version: v0.1.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  **`edgebudget` is a GitHub Action that provides an automated budget gate for Cloudflare Workers by measuring and attributing bundle sizes, identifying cold-start hotspots, and detecting edge-hostile dependencies. It supports multiple input formats, including esbuild metafiles, OpenNext directories, Vite outputs, and local import graphs, and provides detailed reports in HTML format to help developers optimize their scripts within the Cloudflare Workers budget limits.**
---


Version updated for **https://github.com/xudukongju/edgebudget** to version **v0.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/edgebudget-cloudflare-workers-budget-gate) to find the latest changes.

## Action Summary

**`edgebudget` is a GitHub Action that provides an automated budget gate for Cloudflare Workers by measuring and attributing bundle sizes, identifying cold-start hotspots, and detecting edge-hostile dependencies. It supports multiple input formats, including esbuild metafiles, OpenNext directories, Vite outputs, and local import graphs, and provides detailed reports in HTML format to help developers optimize their scripts within the Cloudflare Workers budget limits.**

## What's Changed

Initial GitHub Release & npm OIDC Trusted Publishing release of **edgebudget** — a zero-dependency Cloudflare Workers, OpenNext, and Vite bundle-size (exact level-9 gzip), `nodejs_compat` polyfill attribution, V8 `.cpuprofile` cold-start (400 ms cap), and static edge-trap (`EB001`–`EB005`) budget gate.

### Highlights
- Exact **Free (3 MiB)** / **Paid (10 MiB)** level-9 gzip enforcement across `wrangler --metafile`, build directories, and local entry-graph imports
- Package & `nodejs_compat` polyfill attribution + offline interactive SVG Treemap (`--html`)
- V8 `.cpuprofile` startup CPU attribution (`wrangler check startup`) with 400 ms threshold
- Static edge-trap scanner (`EB001`–`EB005`: dynamic codegen, unbounded `Promise.all(fetch)`, heavy top-level init, dangling async writes, heavy Node deps / unused `nodejs_compat`)
- PR regression diff (`edgebudget diff before.json after.json --fail-on-increase`) & native `node24` GitHub Action with `GITHUB_STEP_SUMMARY` Mermaid breakdown
- Fixes GitHub Marketplace `action.yml` metadata validation (description length & Feather icon) and cleans npm `bin` field

### Install / Usage
```bash
npx edgebudget@0.1.1 demo --html edgebudget-report.html
npx edgebudget@0.1.1 check --dir .open-next --plan free
```
