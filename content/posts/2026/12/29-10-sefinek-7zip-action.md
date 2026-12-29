---
title: Pack with 7-Zip
date: 2026-12-29 10:12:34 +00:00
tags:
  - sefinek
  - GitHub Actions
draft: false
repo: https://github.com/sefinek/7zip-action
marketplace: https://github.com/marketplace/actions/pack-with-7-zip
version: v1.0.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the creation of ZIP and 7z archives using 7-Zip on GitHub-hosted runners. It solves the problem of creating compressed files with varying configurations, including password protection, compression levels, and file inclusion/exclusion criteria. The action includes inputs for source directory, destination path, file and folder selection, exclusion patterns, archive format, encryption, and additional 7-Zip switches. It also creates a smaller 7z archive alongside the ZIP archive for release purposes, and it encrypts archives using AES-256 with a secret provided.
---


Version updated for **https://github.com/sefinek/7zip-action** to version **v1.0.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pack-with-7-zip) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of ZIP and 7z archives using 7-Zip on GitHub-hosted runners. It solves the problem of creating compressed files with varying configurations, including password protection, compression levels, and file inclusion/exclusion criteria. The action includes inputs for source directory, destination path, file and folder selection, exclusion patterns, archive format, encryption, and additional 7-Zip switches. It also creates a smaller 7z archive alongside the ZIP archive for release purposes, and it encrypts archives using AES-256 with a secret provided.

## What's Changed

### Added

- First release.

[1.0.1]: https://github.com/sefinek/7zip-action/releases/tag/v1.0.1

### Checksums
| File | SHA-256 |
|------|---------|
| `7zip-action.zip` | `ab4e0b3f456c840bd490a7707527fb6375b6e6a99940dda43f1752e1feacdefd` |
| `7zip-action.7z` | `7dc9299d9b11056b3e137f525276a6228972e3dbb72dd4d6d983742191bd1f3f` |


**Full Changelog**: https://github.com/sefinek/7zip-action/commits/v1.0.1
