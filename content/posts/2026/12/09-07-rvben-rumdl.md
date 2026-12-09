---
title: rumdl-action
date: 2026-12-09 07:03:59 +00:00
tags:
  - rvben
  - GitHub Actions
draft: false
repo: https://github.com/rvben/rumdl
marketplace: https://github.com/marketplace/actions/rumdl-action
version: v0.4.1
dependentsNumber: "13"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of checking and formatting Markdown files using a fast native binary. It supports broad markdownlint configuration compatibility and built-in support for modern Markdown flavors. The action allows users to run checks, format files, auto-fix violations, create default configurations, and use it in various projects including Firefox, Docker Docs, and Apache Lucene.
---


Version updated for **https://github.com/rvben/rumdl** to version **v0.4.1**.

- This action is used across all versions by **13** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rumdl-action) to find the latest changes.

## Action Summary

This GitHub Action automates the process of checking and formatting Markdown files using a fast native binary. It supports broad markdownlint configuration compatibility and built-in support for modern Markdown flavors. The action allows users to run checks, format files, auto-fix violations, create default configurations, and use it in various projects including Firefox, Docker Docs, and Apache Lucene.

## What's Changed


### Added

- **MD052**: name a definition that continues a paragraph ([244ae56](https://github.com/rvben/rumdl/commit/244ae56f53dbb98774571a22aa6798c252873705))

### Fixed

- **MD053**: check definitions inside blockquotes and nested list items ([7179df9](https://github.com/rvben/rumdl/commit/7179df9f615ead8bd241be57d842a390290e3e00))
- **MD053**: report unused wrapped link reference definitions (#1060) ([5311abc](https://github.com/rvben/rumdl/commit/5311abc04562725fa87c705a9ef606d7f03b37ef))


## Downloads

| File | Platform | Checksum |
|------|----------|----------|
| [rumdl-v0.4.1-x86_64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-unknown-linux-gnu.tar.gz) | Linux x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.4.1-x86_64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-unknown-linux-musl.tar.gz) | Linux x86_64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.4.1-aarch64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-unknown-linux-gnu.tar.gz) | Linux ARM64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.4.1-aarch64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-unknown-linux-musl.tar.gz) | Linux ARM64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.4.1-x86_64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-apple-darwin.tar.gz) | macOS x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.4.1-aarch64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-apple-darwin.tar.gz) | macOS ARM64 (Apple Silicon) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-aarch64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.4.1-x86_64-pc-windows-msvc.zip](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-pc-windows-msvc.zip) | Windows x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.1/rumdl-v0.4.1-x86_64-pc-windows-msvc.zip.sha256) |

## Installation

### Using uv (Recommended)
```bash
uv tool install rumdl
```

### Using pip
```bash
pip install rumdl
```

### Using pipx
```bash
pipx install rumdl
```

### Direct Download
Download the appropriate binary for your platform from the table above, extract it, and add it to your PATH.

