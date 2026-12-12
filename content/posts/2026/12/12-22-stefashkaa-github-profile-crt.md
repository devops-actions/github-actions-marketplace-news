---
title: github-profile-crt
date: 2026-12-12 22:48:11 +00:00
tags:
  - stefashkaa
  - GitHub Actions
draft: false
repo: https://github.com/stefashkaa/github-profile-crt
marketplace: https://github.com/marketplace/actions/github-profile-crt
version: v1.3
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  github-profile-crt is a GitHub Action that generates a CRT-style contribution chart SVG based on user or organization contributions. It automates the creation of such charts, providing a retro-themed visual representation of coding activities. The action supports customization through themes and palettes, and optionally commits the generated files back to the repository for embedding in READMEs.
---


Version updated for **https://github.com/stefashkaa/github-profile-crt** to version **v1.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-profile-crt) to find the latest changes.

## Action Summary

github-profile-crt is a GitHub Action that generates a CRT-style contribution chart SVG based on user or organization contributions. It automates the creation of such charts, providing a retro-themed visual representation of coding activities. The action supports customization through themes and palettes, and optionally commits the generated files back to the repository for embedding in READMEs.

## What's Changed

### Changed

#### Build and dependencies

- Updated pnpm from 12.25.1 to 12.29.0.
- Updated Vite to 8.4.2.

#### Documentation

- Updated the troubleshooting example from `actions/checkout@v5` to `actions/checkout@v7`.

### Fixed

#### Optimization and quality

- Removed shared `neon`/`rainbow` duplication in theme definitions preserving independent palettes and animation differences.

### Security

#### Production dependencies

- Added a pnpm override to update `css-what` from 7.0.0 to 8.1.0, fixing three moderate-severity vulnerabilities in CSS selector parsing and serialization.
