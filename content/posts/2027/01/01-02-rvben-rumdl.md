---
title: rumdl-action
date: 2027-01-01 02:14:20 +00:00
tags:
  - rvben
  - GitHub Actions
draft: false
repo: https://github.com/rvben/rumdl
marketplace: https://github.com/marketplace/actions/rumdl-action
version: v0.5.0
dependentsNumber: "20"
actionType: Composite
actionSummary: |
  ### Main Purpose and Functionality
  
  The `rumdl` GitHub Action automates the process of checking, formatting, and auto-fixing Markdown files to maintain consistency across projects.
  
  ### Problem it Solves
  
  It addresses common Markdown issues by providing a fast, native Rust binary with extensive lint rules. The tool supports various markdown flavors and can automatically detect them based on file names.
  
  ### Key Capabilities
  
  - **Linting**: Checks for common Markdown errors.
  - **Formatting**: Automatically formats files to meet specified style guides.
  - **Auto-fixing**: Fixes lint issues automatically when the `--fix` flag is used.
  - **Configuration**: Supports TOML-based configuration files for custom rules and settings.
  - **Integration**: Offers support for multiple installation options including Rust, Python, standalone binaries.
---


Version updated for **https://github.com/rvben/rumdl** to version **v0.5.0**.

- This action is used across all versions by **20** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rumdl-action) to find the latest changes.

## Action Summary

### Main Purpose and Functionality

The `rumdl` GitHub Action automates the process of checking, formatting, and auto-fixing Markdown files to maintain consistency across projects.

### Problem it Solves

It addresses common Markdown issues by providing a fast, native Rust binary with extensive lint rules. The tool supports various markdown flavors and can automatically detect them based on file names.

### Key Capabilities

- **Linting**: Checks for common Markdown errors.
- **Formatting**: Automatically formats files to meet specified style guides.
- **Auto-fixing**: Fixes lint issues automatically when the `--fix` flag is used.
- **Configuration**: Supports TOML-based configuration files for custom rules and settings.
- **Integration**: Offers support for multiple installation options including Rust, Python, standalone binaries.

## What's Changed


### Breaking Changes

- **code-block-tools**: require permission to run external commands ([3ed4fa4](https://github.com/rvben/rumdl/commit/3ed4fa4773fb27a72c110acdfee2b7402d6cc924))

### Migrating external code-block tools

Project settings can select external commands. Starting with this release,
you must also give rumdl permission to run them, including version checks.

- **CLI and CI.** For trusted projects, review the commands and add
  `--allow-code-block-tools` to `rumdl check` or `rumdl fmt`. To check or
  format only the outer Markdown, use `--no-code-block-tools`. Without
  permission, a file batch that requests external commands exits with
  code 2 before writing any file. Keep the permission flag out of jobs
  that process untrusted contributions.
- **Watch mode.** Review new files and changed tool settings, then restart
  the watcher to approve them.
- **Editors.** Markdown diagnostics continue without approval. Pass
  `--allow-code-block-tools <ROOT>` to `rumdl server` for each trusted
  folder, using an absolute path. Restart after reviewing changed tool
  settings. A nested folder with different settings needs its own approval.
- **Rust library.** Use `RunState::with_external_tools()` to authorize an
  invocation. Direct executor users pass the state to
  `ToolExecutor::with_run_state`.

External commands run with your permissions. Approval does not sandbox them.

### Added

- **MD073**: require a TOC in files longer than N lines (#1171) ([6ce53e6](https://github.com/rvben/rumdl/commit/6ce53e69cddf8b6234592df88a2871d4b0a16026))

### Fixed

- **MD049,MD050**: offer no fix when the new markers would pair up inside the text (#1180) ([03b737f](https://github.com/rvben/rumdl/commit/03b737f0e7e29f695de56a72ea823b5f2e2abc88))
- **discovery**: omit explicitly refused files from wildcard warnings ([e40eee4](https://github.com/rvben/rumdl/commit/e40eee4e9bd1ec41e2e59aad570f095a7418c242))
- **ci**: keep the fuzz lockfile to the dependency cooldown ([2160949](https://github.com/rvben/rumdl/commit/216094981fb643c6ec14e035733c6b620b72d2b1))
- **MD009**: accept hard_break_style in direct rule configuration (#1174) ([53e1235](https://github.com/rvben/rumdl/commit/53e1235945027d7beac1fa14617c3becf08a509b))
- **MD012**: detect trailing blank lines in CRLF documents (#1176) ([0169404](https://github.com/rvben/rumdl/commit/016940468a20317d466c89b8700ae15a25f3695e))
- **MD073**: preserve manual contents lists and generate valid links ([9dd689e](https://github.com/rvben/rumdl/commit/9dd689e8a0051831fe6528b442931b35ff83e8bd))
- **MD063**: distinguish heading attributes from visible text ([6ab2e8e](https://github.com/rvben/rumdl/commit/6ab2e8e255ef72b6adc04b22d75471dafb0a6990))
- **ci**: hold back Oxc updates that need a newer Rust than the MSRV ([84bd4ab](https://github.com/rvben/rumdl/commit/84bd4abf90d936440583a8319cd46ba102328ad2))
- **ci**: read flavor names from the current SchemaStore schema shape ([862f047](https://github.com/rvben/rumdl/commit/862f047e357e15ce0127c9f00d03ac9887edf2d1))
- **MD063**: preserve spaced heading attribute lists (#1161) ([28d7c9f](https://github.com/rvben/rumdl/commit/28d7c9fb941cac442a0e719101e0ed9862d98252))

### Performance

- **discovery**: avoid reclassifying walked files ([991229c](https://github.com/rvben/rumdl/commit/991229c97b933018e877d2caf610740269265d91))
- reuse list and emphasis events for braces outside headings ([2e91f03](https://github.com/rvben/rumdl/commit/2e91f035d632dcb1d728aefdbe831be13d0a0713))
- **MD054**: skip link fix planning when all styles are allowed ([e54c846](https://github.com/rvben/rumdl/commit/e54c8466b9755801badbb52ee3c5700528aadbea))


## Downloads

| File | Platform | Checksum |
|------|----------|----------|
| [rumdl-v0.5.0-x86_64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-unknown-linux-gnu.tar.gz) | Linux x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.5.0-x86_64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-unknown-linux-musl.tar.gz) | Linux x86_64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.5.0-aarch64-unknown-linux-gnu.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-unknown-linux-gnu.tar.gz) | Linux ARM64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-unknown-linux-gnu.tar.gz.sha256) |
| [rumdl-v0.5.0-aarch64-unknown-linux-musl.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-unknown-linux-musl.tar.gz) | Linux ARM64 (musl) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [rumdl-v0.5.0-x86_64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-apple-darwin.tar.gz) | macOS x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.5.0-aarch64-apple-darwin.tar.gz](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-apple-darwin.tar.gz) | macOS ARM64 (Apple Silicon) | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-aarch64-apple-darwin.tar.gz.sha256) |
| [rumdl-v0.5.0-x86_64-pc-windows-msvc.zip](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-pc-windows-msvc.zip) | Windows x86_64 | [checksum](https://github.com/rvben/rumdl/releases/download/v0.5.0/rumdl-v0.5.0-x86_64-pc-windows-msvc.zip.sha256) |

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

