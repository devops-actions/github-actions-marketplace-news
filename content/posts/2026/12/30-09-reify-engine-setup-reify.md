---
title: Setup Reify C++23 Engine & Gate
date: 2026-12-30 09:39:52 +00:00
tags:
  - reify-engine
  - GitHub Actions
draft: false
repo: https://github.com/reify-engine/setup-reify
marketplace: https://github.com/marketplace/actions/setup-reify-c-23-engine-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs and cryptographically verifies the Reify C++23 Engine CLI and relocatable SDK on GitHub-hosted runners. It supports installation of the engine, verification of its deterministic state hash, execution of headless `reify gate`, and uploading receipt files via GitHub Actions artifacts. The action is designed to simplify setup for CI pipelines where Reify is used for building and verifying blockchain applications.
---


Version updated for **https://github.com/reify-engine/setup-reify** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-reify-c-23-engine-gate) to find the latest changes.

## Action Summary

This GitHub Action installs and cryptographically verifies the Reify C++23 Engine CLI and relocatable SDK on GitHub-hosted runners. It supports installation of the engine, verification of its deterministic state hash, execution of headless `reify gate`, and uploading receipt files via GitHub Actions artifacts. The action is designed to simplify setup for CI pipelines where Reify is used for building and verifying blockchain applications.

## What's Changed

Initial stable release of `reify-engine/setup-reify` (`@v1` / `@v1.0.0`).

### Highlights
- Supports GitHub-hosted `ubuntu-24.04` (`x86_64`) and `macos-15` (`arm64` Apple Silicon) runners.
- Downloads and SHA-256 verifies Reify SDK `v0.3.0` against `SHA256SUMS.txt` and pinned digests.
- Exports `reify` to `PATH`, plus `REIFY_SDK_ROOT`, `REIFY_SDK_PREFIX`, and `CMAKE_PREFIX_PATH`.
- Verifies deterministic execution via `reify continuum --cleave-check --field-chain` (`0x90fdf34131d53b25`).
- Optional headless `reify gate` verification with `receipt.sha256` artifact upload.
- Publishes official OCI container `ghcr.io/reify-engine/reify-sdk:0.3.0` & `:latest` with the 29-tool Python 3 MCP stdio server (`reify-mcp`).

Star the core engine: https://github.com/reify-engine/reify
