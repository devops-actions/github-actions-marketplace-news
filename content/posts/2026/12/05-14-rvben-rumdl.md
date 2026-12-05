---
title: rumdl-action
date: 2026-12-05 14:29:59 +00:00
tags:
  - rvben
  - GitHub Actions
draft: false
repo: https://github.com/rvben/rumdl
marketplace: https://github.com/marketplace/actions/rumdl-action
version: v0.3.11
dependentsNumber: "13"
actionType: Composite
actionSummary: |
  This GitHub Action automates Markdown linting and formatting using a fast native binary. It solves problems related to enforcing consistent markdown standards and improving feedback cycles by automatically checking and fixing files. Key capabilities include comprehensive lint rules, automatic formatting with `--fix`, integration with Rust doc comments, and support for multiple markdown flavors.
---


Version updated for **https://github.com/rvben/rumdl** to version **v0.3.11**.

- This action is used across all versions by **13** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rumdl-action) to find the latest changes.

## Action Summary

This GitHub Action automates Markdown linting and formatting using a fast native binary. It solves problems related to enforcing consistent markdown standards and improving feedback cycles by automatically checking and fixing files. Key capabilities include comprehensive lint rules, automatic formatting with `--fix`, integration with Rust doc comments, and support for multiple markdown flavors.

## What's Changed


### Added

- **check-assets**: accept a single directory and an --exclude flag ([4f6dd60](https://github.com/rvben/rumdl/commit/4f6dd608bee6661c69702558d892a8dad879b8ca))
- **MD097**: flag inline formatting in pipe table headers ([f2ac1e5](https://github.com/rvben/rumdl/commit/f2ac1e50bce9e8d073abf8ea58408e53c937ebaa))

### Fixed

- **config**: align MD044 defaults and clarify rule documentation ([f1c771e](https://github.com/rvben/rumdl/commit/f1c771e22d52c12972d459be736f7db57daf057e))
- Preserve JSX blocks, code fences, and table-adjacent MDX comments during formatting ([9a352cd](https://github.com/rvben/rumdl/commit/9a352cd0e11bd2ee51ba01fa3342f2d21e4aa762))
- **MD026**: check trailing heading punctuation before inline HTML comments ([9a352cd](https://github.com/rvben/rumdl/commit/9a352cd0e11bd2ee51ba01fa3342f2d21e4aa762))
- **MD013**: recognize Japanese commas as semantic line-break points ([9a352cd](https://github.com/rvben/rumdl/commit/9a352cd0e11bd2ee51ba01fa3342f2d21e4aa762))
- **mkdocs**: preserve admonition boundaries during autofix ([7b3d918](https://github.com/rvben/rumdl/commit/7b3d918b5a746ed1ac12003bcc39a2eb09601de9))
- **mkdocs**: lint rendered bodies of compact admonitions ([e72e590](https://github.com/rvben/rumdl/commit/e72e5903bb4a21907ba2bd0e82599e6189b28ee2))
- **MD013,MD064**: agree on sentence spacing after symbols ([4938d97](https://github.com/rvben/rumdl/commit/4938d97e3116d10a217f2f02eb279534785e072f))
- **MD013,MD064**: use parsed delimiters for sentence spacing ([b07e59f](https://github.com/rvben/rumdl/commit/b07e59f49c4600c89fe7c418fb810f095f05c854))
- **exdoc**: keep shared runtimes available during cleanup ([4ce7cac](https://github.com/rvben/rumdl/commit/4ce7cacb63d0961b03571ca6c84247cd6b9f37ad))
- recognize sentences that end inside emphasis ([aad6b9b](https://github.com/rvben/rumdl/commit/aad6b9b2e8e0c5a244cbb1c6544df2ba72defddf))
- **ci**: reuse the SchemaStore pull request across releases ([b545380](https://github.com/rvben/rumdl/commit/b5453805129ab3961209f14566114da0193a236c))


## Downloads

| File | Platform | Checksum |
|------|----------|----------|
| [rumdl-v0.3.11-x86_64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-unknown-linux-gnu.tar.gz) | Linux x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.3.11-x86_64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-unknown-linux-musl.tar.gz) | Linux x86_64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.3.11-aarch64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-unknown-linux-gnu.tar.gz) | Linux ARM64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.3.11-aarch64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-unknown-linux-musl.tar.gz) | Linux ARM64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.3.11-x86_64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-apple-darwin.tar.gz) | macOS x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.3.11-aarch64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-apple-darwin.tar.gz) | macOS ARM64 (Apple Silicon) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-aarch64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.3.11-x86_64-pc-windows-msvc.zip](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-pc-windows-msvc.zip) | Windows x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.3.11/rumdl-v0.3.11-x86_64-pc-windows-msvc.zip.sha256) |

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

