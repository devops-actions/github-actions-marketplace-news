---
title: Runtime and Dependency Bump
date: 2026-12-31 18:53:09 +00:00
tags:
  - hayat01sh1da
  - GitHub Actions
draft: false
repo: https://github.com/hayat01sh1da/runtime-and-dependency-bump-action
marketplace: https://github.com/marketplace/actions/runtime-and-dependency-bump
version: v0.2.0
dependentsNumber: "17"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of keeping Python, Ruby, and Node.js versions and their respective dependencies up-to-date. It periodically checks if there are newer versions available for these languages and packages, opens a pull request with detailed release notes and dependency graphs, and ensures that updates follow semantic versioning standards.
---


Version updated for **https://github.com/hayat01sh1da/runtime-and-dependency-bump-action** to version **v0.2.0**.

- This action is used across all versions by **17** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runtime-and-dependency-bump) to find the latest changes.

## Action Summary

This GitHub Action automates the process of keeping Python, Ruby, and Node.js versions and their respective dependencies up-to-date. It periodically checks if there are newer versions available for these languages and packages, opens a pull request with detailed release notes and dependency graphs, and ensures that updates follow semantic versioning standards.

## What's Changed

Adds Node.js to **Runtime and Dependency Bump** — use it with `uses: hayat01sh1da/runtime-and-dependency-bump-action@v0.2.0`.

## 1. Added

- `language: nodejs` runs the pinned `spreen-bump` 1.0.0 from [npm](https://www.npmjs.com/package/spreen-bump): `runtime` bumps the version in `.node-version` or `.nvmrc`, and `packages` updates pnpm and the packages of a `package.json`.

Python and Ruby work as before.

## 2. Full Changelog

https://github.com/hayat01sh1da/runtime-and-dependency-bump-action/compare/v0.1.0...v0.2.0

