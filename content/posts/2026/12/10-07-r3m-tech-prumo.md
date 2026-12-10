---
title: Prumo — static site check
date: 2026-12-10 07:20:43 +00:00
tags:
  - r3m-tech
  - GitHub Actions
draft: false
repo: https://github.com/r3m-tech/prumo
marketplace: https://github.com/marketplace/actions/prumo-static-site-check
version: v1.3.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  Prumo is a GitHub Action that checks static websites published from a `docs/` folder against various standards, including references, unused files, sitemap, SEO, JSON-LD, accessibility, CSP, security headers, web manifest, and valid HTML. It runs as both a GitHub Action and an npm package and analyzes the site only, not fetching from live sites. Prumo shows issues in pull requests as annotations and fails the job on any check failure.
---


Version updated for **https://github.com/r3m-tech/prumo** to version **v1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/prumo-static-site-check) to find the latest changes.

## Action Summary

Prumo is a GitHub Action that checks static websites published from a `docs/` folder against various standards, including references, unused files, sitemap, SEO, JSON-LD, accessibility, CSP, security headers, web manifest, and valid HTML. It runs as both a GitHub Action and an npm package and analyzes the site only, not fetching from live sites. Prumo shows issues in pull requests as annotations and fails the job on any check failure.

## What's Changed

## [1.3.0](https://github.com/r3m-tech/prumo/compare/v1.2.6...v1.3.0) (2026-12-09)


### Features

* check every page's external origins against its CSP ([#38](https://github.com/r3m-tech/prumo/issues/38)) ([4129459](https://github.com/r3m-tech/prumo/commit/41294591e4446e9af774781902f4b7feaf142dd0))
* prumo live checks the published site ([#39](https://github.com/r3m-tech/prumo/issues/39)) ([1f8ce2c](https://github.com/r3m-tech/prumo/commit/1f8ce2c827ddd5a009ada1515d6b077f839ebf88))
