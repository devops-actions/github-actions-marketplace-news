---
title: "Setup Amplitude Audio SDK"
date: 2027-01-02 02:57:03 +00:00
tags:
  - "AmplitudeAudio"
  - GitHub Actions
draft: false
repo: "https://github.com/AmplitudeAudio/action-setup-sdk"
marketplace: "https://github.com/marketplace/actions/setup-amplitude-audio-sdk"
version: "v0.2.1"
dependentsNumber: "2"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action automates the process of downloading and installing Amplitude Audio SDK binaries for various platforms in CI/CD workflows. It supports multiple platforms, including Windows, Linux, macOS, Android, and iOS, and provides options to specify the build configuration (debug or release) and installation directory. The action is useful for plugins and projects that require Amplitude Audio at compile time."
---


Version updated for **https://github.com/AmplitudeAudio/action-setup-sdk** to version **v0.2.1**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-amplitude-audio-sdk) to find the latest changes.

## Action Summary

This GitHub Action automates the process of downloading and installing Amplitude Audio SDK binaries for various platforms in CI/CD workflows. It supports multiple platforms, including Windows, Linux, macOS, Android, and iOS, and provides options to specify the build configuration (debug or release) and installation directory. The action is useful for plugins and projects that require Amplitude Audio at compile time.

## What's Changed

## What's Changed

### Fixes
- **Nightly builds are found again**: `version: nightly` failed with `No <platform> nightly build found` when the 30 newest artifacts of the SDK repository were test results or builds of other branches. The action now looks up each build by its name (#45)
- **Forks are ignored**: a build from a fork whose branch is named `develop` is no longer taken for a nightly build (#45)

Inputs, outputs and platform names are the same as in v0.2.0.

**Full Changelog**: https://github.com/AmplitudeAudio/action-setup-sdk/compare/v0.2.0...v0.2.1

