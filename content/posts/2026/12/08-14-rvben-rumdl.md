---
title: rumdl-action
date: 2026-12-08 14:44:09 +00:00
tags:
  - rvben
  - GitHub Actions
draft: false
repo: https://github.com/rvben/rumdl
marketplace: https://github.com/marketplace/actions/rumdl-action
version: v0.4.0
dependentsNumber: "13"
actionType: Composite
actionSummary: |
  **Summary:**
  
  rumdl is a fast native binary that checks and formats Markdown with broad markdownlint configuration compatibility and built-in support for modern Markdown flavors. It provides linting, formatting, caching, and editor integration in a single tool, with 94 lint rules covering common Markdown issues. Users can format files automatically with `--fix` and create a default configuration file to keep Markdown consistent without pulling slow feedback out of the editor and CI loop.
---


Version updated for **https://github.com/rvben/rumdl** to version **v0.4.0**.

- This action is used across all versions by **13** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rumdl-action) to find the latest changes.

## Action Summary

**Summary:**

rumdl is a fast native binary that checks and formats Markdown with broad markdownlint configuration compatibility and built-in support for modern Markdown flavors. It provides linting, formatting, caching, and editor integration in a single tool, with 94 lint rules covering common Markdown issues. Users can format files automatically with `--fix` and create a default configuration file to keep Markdown consistent without pulling slow feedback out of the editor and CI loop.

## What's Changed


### Breaking Changes

- Rust callers that construct `MD060Config` with every field must add `empty_cell: rumdl_lib::rules::EmptyCell::Single` or end the literal with `..Default::default()` ([316d600](https://github.com/rvben/rumdl/commit/316d6000845e7c83363837a8058c4c1e602db3f1))

### Added

- For Mintlify projects, set `empty-cell = "padded"` under `[MD060]` with `style = "compact"` and the default padding width of 1 to write empty cells as `|  |`. The default `single` setting writes `| |`, matching mdformat.
- **config**: detect the mkdocs flavor from mkdocs.yml and zensical.toml ([9cc6fd5](https://github.com/rvben/rumdl/commit/9cc6fd5138851739bf835f82c72a3a8099c0ca66))
- Enable MD099 to prefer literal Unicode characters over safe HTML character references. Enable MD100 to flag likely unnecessary punctuation escapes in prose ([0344cc0](https://github.com/rvben/rumdl/commit/0344cc0f42ffe0db438054c84fa4c9375af275b9))
- Enable MD098 to flag disable comments that omit rule selectors ([9d52da1](https://github.com/rvben/rumdl/commit/9d52da1b160a95e094afed3d2be637ea4d5b863e))

### Fixed

- Require serde_json 1.0.157 or later to address JSON validation and stack overflow advisories ([2da04ed](https://github.com/rvben/rumdl/commit/2da04edc90715d4efb28500b578003c73dc51ddd)).
- **lists**: use parser ownership to format nested and MDX lists ([99fa479](https://github.com/rvben/rumdl/commit/99fa479f2dd91aa1ed5c563066082df4a0bedc18))
- **tables**: preserve row prefixes during table repairs ([f18c4d0](https://github.com/rvben/rumdl/commit/f18c4d0cede093044624103baa494f949078ced6))
- **MD060**: preserve table indentation inside JSX components ([d3a041d](https://github.com/rvben/rumdl/commit/d3a041d8c770ddd50fe433dc697761c5dfd9dd4b))
- **MD013**: preserve sibling list items after fenced JSX examples ([225e93e](https://github.com/rvben/rumdl/commit/225e93e78d167be5d3eb196825d438fc25b956cc))
- **myst**: keep targets attached to tables and fences ([6832628](https://github.com/rvben/rumdl/commit/6832628bc3c8ad821515a27fcfc69d3efdbd5e0a))
- **MD044**: key the violation cache by flavor ([741f79d](https://github.com/rvben/rumdl/commit/741f79dcaa680be337fa3ae3189aa19bacee1ea2))
- **MD052**: recognize reference definitions after Jinja control tags ([b6393f1](https://github.com/rvben/rumdl/commit/b6393f14a472ab334aef519f91d5f7ef8cca976b))
- **lsp**: find the reflow action's inline MD013 settings by the document's flavor ([0c527f2](https://github.com/rvben/rumdl/commit/0c527f2ff77aa1f389d261b353199f73c383f3a6))
- **lsp**: select files without the discovered config under editorOnly ([029c2e4](https://github.com/rvben/rumdl/commit/029c2e499064083c69bbffd1673e2c1bff256e5a))
- **lsp**: offer fence languages by the MD040 settings diagnostics use ([b6ed0d0](https://github.com/rvben/rumdl/commit/b6ed0d0bcbdeee8c26aed832c06d88f9f99efb02))
- **lsp**: read no config file under rumdl server --no-config ([b638f2b](https://github.com/rvben/rumdl/commit/b638f2b4232c8cd729252caf0b35666482f50f06))
- **lsp**: ignore the discovered config under editorOnly without editor settings ([7d7725f](https://github.com/rvben/rumdl/commit/7d7725f9e6ff5a821f721f3a0f21b6f6b18daa0d))
- **cache**: key cached reports by the file's flavor ([62889f2](https://github.com/rvben/rumdl/commit/62889f27ddeacbdff6969228b0dacf79ed522b06))
- **MD007**: apply MkDocs list indentation to per-file-flavor files ([03c33b1](https://github.com/rvben/rumdl/commit/03c33b1c7666cdb174b9f2b730993fb3c029482a))


## Downloads

| File | Platform | Checksum |
|------|----------|----------|
| [rumdl-v0.4.0-x86_64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-unknown-linux-gnu.tar.gz) | Linux x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.4.0-x86_64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-unknown-linux-musl.tar.gz) | Linux x86_64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.4.0-aarch64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-unknown-linux-gnu.tar.gz) | Linux ARM64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.4.0-aarch64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-unknown-linux-musl.tar.gz) | Linux ARM64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.4.0-x86_64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-apple-darwin.tar.gz) | macOS x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.4.0-aarch64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-apple-darwin.tar.gz) | macOS ARM64 (Apple Silicon) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-aarch64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.4.0-x86_64-pc-windows-msvc.zip](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-pc-windows-msvc.zip) | Windows x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.4.0/rumdl-v0.4.0-x86_64-pc-windows-msvc.zip.sha256) |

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

