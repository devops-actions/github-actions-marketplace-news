---
title: "Build & bundle a Roves game"
date: 2027-01-02 02:38:55 +00:00
tags:
  - "DRincs-Productions"
  - GitHub Actions
draft: false
repo: "https://github.com/DRincs-Productions/roves-action"
marketplace: "https://github.com/marketplace/actions/build-bundle-a-roves-game"
version: "v1.3.1"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "This GitHub Action packages a pre-built web game as a native app using Roves, handling desktop (Windows, macOS, Linux) and mobile platforms. It downloads the latest Roves CEF player or native WebView path for each platform, copies the game files into the appropriate folder, applies an icon, and zips the result. The action supports standard and Steam variants, as well as an opt-in MCP-enabled package for Windows. It does not build the game's web content itself but relies on a bundler (Vite, webpack) to generate `index.html`."
---


Version updated for **https://github.com/DRincs-Productions/roves-action** to version **v1.3.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/build-bundle-a-roves-game) to find the latest changes.

## Action Summary

This GitHub Action packages a pre-built web game as a native app using Roves, handling desktop (Windows, macOS, Linux) and mobile platforms. It downloads the latest Roves CEF player or native WebView path for each platform, copies the game files into the appropriate folder, applies an icon, and zips the result. The action supports standard and Steam variants, as well as an opt-in MCP-enabled package for Windows. It does not build the game's web content itself but relies on a bundler (Vite, webpack) to generate `index.html`.

## What's Changed

**Full Changelog**: https://github.com/DRincs-Productions/roves-action/compare/v1.3.0...v1.3.1
