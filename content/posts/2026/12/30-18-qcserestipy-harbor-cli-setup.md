---
title: Harbor CLI Setup
date: 2026-12-30 18:56:44 +00:00
tags:
  - qcserestipy
  - GitHub Actions
draft: false
repo: https://github.com/qcserestipy/harbor-cli-setup
marketplace: https://github.com/marketplace/actions/harbor-cli-setup
version: v0.0.4
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the setup and management of the Harbor CLI tool by downloading, verifying, or building it from source. It supports both specific versions and the latest release, providing a convenient way to integrate Harbor CLI into CI/CD pipelines without manual intervention. The action includes features for SHA-256 checksum verification and automatic version validation, ensuring secure and reliable usage of Harbor CLI in various environments.
---


Version updated for **https://github.com/qcserestipy/harbor-cli-setup** to version **v0.0.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/harbor-cli-setup) to find the latest changes.

## Action Summary

This GitHub Action automates the setup and management of the Harbor CLI tool by downloading, verifying, or building it from source. It supports both specific versions and the latest release, providing a convenient way to integrate Harbor CLI into CI/CD pipelines without manual intervention. The action includes features for SHA-256 checksum verification and automatic version validation, ensuring secure and reliable usage of Harbor CLI in various environments.

## What's Changed

## What's changed

- **Windows installs fixed**: the installer now finds `harbor-cli.exe` inside Windows release zips (previous versions could never locate the binary on Windows).
- Source builds use a current Go toolchain (`go-version: stable`), fixing builds against harbor-cli >= 0.0.29.
- The `version` output is now actually set, and all outputs (`version`, `path`, `tag`, `git-commit`, `go-version`, `build-time`) are declared in action.yml and documented.
- Dead code removed (unused clone/build paths, stale dist artifacts); bundle built directly from `src/index.ts`.
- Dependabot enabled for npm and GitHub Actions updates.
- License metadata corrected to Apache-2.0.

Note: `v0.0.3` was tagged but never released; use `v0.0.4`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
