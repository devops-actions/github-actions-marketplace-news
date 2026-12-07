---
title: Japanese LaTeX
date: 2026-12-07 14:23:41 +00:00
tags:
  - teruyamato0731
  - GitHub Actions
draft: false
repo: https://github.com/teruyamato0731/docker-latex-ja
marketplace: https://github.com/marketplace/actions/japanese-latex
version: v0.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action provides Docker-based Ubuntu images with Japanese LaTeX support, including LuaLaTeX (LuaTeX-ja) and upLaTeX (dvipdfmx), along with latexmk, Biber, BibTeX, upBibTeX, Noto CJK and IPAex fonts. It automates the compilation of LaTeX documents using docker-latex-ja images or GitHub Actions, supports VS Code Dev Containers for editing and provides quick start guides, release tags, documentation links, and a development guide for contributors.
---


Version updated for **https://github.com/teruyamato0731/docker-latex-ja** to version **v0.3.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/japanese-latex) to find the latest changes.

## Action Summary

This GitHub Action provides Docker-based Ubuntu images with Japanese LaTeX support, including LuaLaTeX (LuaTeX-ja) and upLaTeX (dvipdfmx), along with latexmk, Biber, BibTeX, upBibTeX, Noto CJK and IPAex fonts. It automates the compilation of LaTeX documents using docker-latex-ja images or GitHub Actions, supports VS Code Dev Containers for editing and provides quick start guides, release tags, documentation links, and a development guide for contributors.

## What's Changed

This release introduces a Composite GitHub Action for Japanese LaTeX builds and improves CI performance.

## What's New

### GitHub Action Support

- Added a Composite GitHub Action for running commands in the Japanese LaTeX environment.
- Supports custom Docker images, working directories, and Bash scripts.
- Runs `latexmk` by default.

### CI

- Added GitHub Actions build caching.
- Adopted the containerd image store and Docker Buildx Docker driver.
- Skip documentation-only pull requests and cancel superseded PR workflows.
- Added Composite Action smoke tests.

### Documentation

- Added a dedicated GitHub Action guide.
- Updated usage examples to v0.3.0.

## Getting Started

Add the following step to a GitHub Actions workflow after checking out the document:

```yaml
- uses: teruyamato0731/docker-latex-ja@v0.3.0
  with:
    run: latexmk -Werror
```

## Container Images

| Variant | Image |
| --- | --- |
| Build-only | `ghcr.io/teruyamato0731/latex-ja:0.3.0` |
| Dev Container | `ghcr.io/teruyamato0731/latex-ja:0.3.0-devcontainer` |

Supported platform: `linux/amd64`.

See the [GitHub Action guide](https://github.com/teruyamato0731/docker-latex-ja/blob/v0.3.0/docs/action.md) for usage and configuration.

**Full Changelog**: https://github.com/teruyamato0731/docker-latex-ja/compare/v0.2.0...v0.3.0
