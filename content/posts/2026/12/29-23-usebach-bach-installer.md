---
title: Bach Installer
date: 2026-12-29 23:41:39 +00:00
tags:
  - usebach
  - GitHub Actions
draft: false
repo: https://github.com/usebach/bach-installer
marketplace: https://github.com/marketplace/actions/bach-installer
version: v0.12.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Bach Installer automates the process of creating installer files for Windows and macOS applications. It takes a project folder and its build output, along with a configuration file (`bach.toml`), to generate a single executable setup file without needing an installer script or administrator privileges. This makes it easy for developers to distribute their applications directly to end-users with a clean installation process that includes updates and an uninstaller.
---


Version updated for **https://github.com/usebach/bach-installer** to version **v0.12.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bach-installer) to find the latest changes.

## Action Summary

Bach Installer automates the process of creating installer files for Windows and macOS applications. It takes a project folder and its build output, along with a configuration file (`bach.toml`), to generate a single executable setup file without needing an installer script or administrator privileges. This makes it easy for developers to distribute their applications directly to end-users with a clean installation process that includes updates and an uninstaller.

## What's Changed

### Fixes

- Fix installer buttons wrapping onto a second row (#57) ([bdaf37e](https://github.com/usebach/bach-installer/commit/bdaf37e1b818b53e57f74cec9f32223e0f7b98fc))

### Improvements

- Publish to npm through trusted publishing instead of a token ([3a63db3](https://github.com/usebach/bach-installer/commit/3a63db368b4512e875c9b5d1f4c0d0230d8abb01))

All changes: [v0.12...v0.12.1](https://github.com/usebach/bach-installer/compare/v0.12...v0.12.1)

### Install

Download **bach-0.12.1-windows-x64.zip** below and unzip it. Keep `bach.exe` and `bach-setup.exe` together, then run `bach init` in your project and `bach build`. The README inside walks through it.

The binaries aren't code-signed yet, so Windows SmartScreen may warn the first time you run an installer you built: choose **More info → Run anyway**, or sign your setup file (see docs/signing.md).

