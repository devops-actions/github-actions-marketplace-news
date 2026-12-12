---
title: GitHub Actions Timeline Graph
date: 2026-12-12 15:06:08 +00:00
tags:
  - SebastianSiedler
  - GitHub Actions
draft: false
repo: https://github.com/SebastianSiedler/gha-timeline-graph
marketplace: https://github.com/marketplace/actions/github-actions-timeline-graph
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `gha-timeline-graph` GitHub Action renders detailed duration-proportional pipeline timelines and Jenkins-style DAGs of GitHub Actions workflow runs, highlighting critical paths. It supports zero storage and private repo access without using database tokens or GitHub tokens on the Worker. Users can customize layout modes, filter views, and toggle themes interactively through an embedded SVG viewer.
---


Version updated for **https://github.com/SebastianSiedler/gha-timeline-graph** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-actions-timeline-graph) to find the latest changes.

## Action Summary

The `gha-timeline-graph` GitHub Action renders detailed duration-proportional pipeline timelines and Jenkins-style DAGs of GitHub Actions workflow runs, highlighting critical paths. It supports zero storage and private repo access without using database tokens or GitHub tokens on the Worker. Users can customize layout modes, filter views, and toggle themes interactively through an embedded SVG viewer.

## What's Changed

## [1.1.0](https://github.com/SebastianSiedler/gha-timeline-graph/compare/v1.0.0...v1.1.0) (2026-12-08)


### Features

* add interactive example playground to landing page and regenerate docs SVGs ([#19](https://github.com/SebastianSiedler/gha-timeline-graph/issues/19)) ([a7d5409](https://github.com/SebastianSiedler/gha-timeline-graph/commit/a7d5409c13f1c5860e0732098728cea755ab4119))
* add Jenkins Blue Ocean-style DAG layout mode (mode=dag) ([#21](https://github.com/SebastianSiedler/gha-timeline-graph/issues/21)) ([7314290](https://github.com/SebastianSiedler/gha-timeline-graph/commit/7314290002b06504830035889ea6e6d94d3c1768))
* add OpenGraph preview image, paginate action jobs, and refresh README ([#33](https://github.com/SebastianSiedler/gha-timeline-graph/issues/33)) ([65fe1ef](https://github.com/SebastianSiedler/gha-timeline-graph/commit/65fe1ef61b66b2f700fb1e8feb6f9ff45be3869d))
* add show-waits parameter (default true) to hide Wait for steps ([#18](https://github.com/SebastianSiedler/gha-timeline-graph/issues/18)) ([c7cb7f1](https://github.com/SebastianSiedler/gha-timeline-graph/commit/c7cb7f13365f8d0a682471c9862b7e615d597a1f))
* clean cross-job timeline connectors and promote critical-only to URL/Action parameter ([#25](https://github.com/SebastianSiedler/gha-timeline-graph/issues/25)) ([f65a3b8](https://github.com/SebastianSiedler/gha-timeline-graph/commit/f65a3b830a4f503c8eeb3d84986cc1107c164267))
* manage GitHub repository metadata via [@alchemy](https://github.com/alchemy).run/github ([#14](https://github.com/SebastianSiedler/gha-timeline-graph/issues/14)) ([be45e1d](https://github.com/SebastianSiedler/gha-timeline-graph/commit/be45e1dea4f762b1d38daee41fb87c4c5401a688))
* migrate HTML views to @effect/ui components with HtmlScene tests ([#26](https://github.com/SebastianSiedler/gha-timeline-graph/issues/26)) ([ff5f6df](https://github.com/SebastianSiedler/gha-timeline-graph/commit/ff5f6dfc78b904d1aa49f75d6a991d776268d6a1))
* polish landing page UI, add SEO metadata/sitemap/robots, and use history replace for toggles ([#27](https://github.com/SebastianSiedler/gha-timeline-graph/issues/27)) ([0936f57](https://github.com/SebastianSiedler/gha-timeline-graph/commit/0936f57e7835cdeab096b9eca0ec8e6e2c93d7a9))
* require WORKER_GITHUB_TOKEN for production Alchemy deploys ([#32](https://github.com/SebastianSiedler/gha-timeline-graph/issues/32)) ([af816f6](https://github.com/SebastianSiedler/gha-timeline-graph/commit/af816f68efa276913f581f7be2d6f85735e58149))
* share SiteHeader/SiteFooter and polish RunPage layout ([#30](https://github.com/SebastianSiedler/gha-timeline-graph/issues/30)) ([5bf461c](https://github.com/SebastianSiedler/gha-timeline-graph/commit/5bf461c7eb4a5b7b2c8e58dbecc5ad2cce0a1e2c))
* sync landing page GitHub Actions embed snippet with selected options ([#23](https://github.com/SebastianSiedler/gha-timeline-graph/issues/23)) ([bb34fd2](https://github.com/SebastianSiedler/gha-timeline-graph/commit/bb34fd2d78ed5beedb245945085572f2e9193c96))
* use orthogonal rounded-elbow rails and symmetric padding in DAG layout ([#24](https://github.com/SebastianSiedler/gha-timeline-graph/issues/24)) ([5c8bad0](https://github.com/SebastianSiedler/gha-timeline-graph/commit/5c8bad00613d0f87d82dfeed8b518f2f62c94eca))


### Bug Fixes

* cache GitHub jobs JSON instead of immutable HTML and center solo DAG columns ([#29](https://github.com/SebastianSiedler/gha-timeline-graph/issues/29)) ([18a742d](https://github.com/SebastianSiedler/gha-timeline-graph/commit/18a742d6eb9ab617f7e3c0c09cae68eda74e3705))
* preserve snapshot elapsed duration for in_progress steps ([#16](https://github.com/SebastianSiedler/gha-timeline-graph/issues/16)) ([312a046](https://github.com/SebastianSiedler/gha-timeline-graph/commit/312a046b684e57fbe3b20fd38c655c3e021968fa))
* remove unsupported changelog-path input from release-please ([#12](https://github.com/SebastianSiedler/gha-timeline-graph/issues/12)) ([d2f311f](https://github.com/SebastianSiedler/gha-timeline-graph/commit/d2f311fdf1e662c5d32bfcfe0d44df8d0ae0fc82))
* require time overlap when grouping parallel DAG stages (fixes 1s sequential steps) ([#28](https://github.com/SebastianSiedler/gha-timeline-graph/issues/28)) ([fcd0838](https://github.com/SebastianSiedler/gha-timeline-graph/commit/fcd0838d7f0e96333d43a5779f67dbc67cc85248))
* serve /favicon.ico and wire optional WORKER_GITHUB_TOKEN in deploy workflow ([#31](https://github.com/SebastianSiedler/gha-timeline-graph/issues/31)) ([d3f080b](https://github.com/SebastianSiedler/gha-timeline-graph/commit/d3f080b1b54556d0192eb3b18d24afc345b3ec7a))
* use segmented Timeline/DAG/Compact mode switcher in run view ([#22](https://github.com/SebastianSiedler/gha-timeline-graph/issues/22)) ([be9445c](https://github.com/SebastianSiedler/gha-timeline-graph/commit/be9445c6436e35ebca39850e03b091a7f8bdb478))
