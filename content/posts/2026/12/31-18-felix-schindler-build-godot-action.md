---
title: Build Godot Games
date: 2026-12-31 18:08:47 +00:00
tags:
  - felix-schindler
  - GitHub Actions
draft: false
repo: https://github.com/felix-schindler/build-godot-action
marketplace: https://github.com/marketplace/actions/build-godot-games
version: v2.0.1
dependentsNumber: "10"
actionType: Docker
actionSummary: |
  This GitHub Action automates the process of building a Godot game project across different platforms (Linux, Windows, and macOS). It allows users to specify export presets, enable or disable debug mode, and customize the build output directory. The action is configured via environment variables and supports matrix execution for multiple platform builds.
---


Version updated for **https://github.com/felix-schindler/build-godot-action** to version **v2.0.1**.

- This action is used across all versions by **10** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/build-godot-games) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building a Godot game project across different platforms (Linux, Windows, and macOS). It allows users to specify export presets, enable or disable debug mode, and customize the build output directory. The action is configured via environment variables and supports matrix execution for multiple platform builds.

## What's Changed

- fix: create the build folder before exporting
- fix: quote paths so workspaces and `projectDir` with spaces work when packaging
- fix: only copy Godot export templates when the source exists and home differs from `/root`
- make `name` input optional; it is now documented as a build log label only (the export filename comes from the preset's `export_path`)
- remove obsolete `com.github.actions.*` Docker labels and use `COPY` instead of `ADD`
- docs: update example workflow to `actions/checkout@v7` and `actions/upload-artifact@v7`
- docs: fix artifact upload path, outputs documentation and typos

