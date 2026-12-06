---
title: Meu Status Card
date: 2026-12-06 22:53:42 +00:00
tags:
  - RodrigoGalvao9
  - GitHub Actions
draft: false
repo: https://github.com/RodrigoGalvao9/status-card
marketplace: https://github.com/marketplace/actions/meu-status-card
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Status Card GitHub Action generates a customizable stats card for your GitHub profile using GitHub Actions. It allows users to configure the card's appearance and update frequency, with options to display various metrics such as contributions, commits, pull requests, repositories, language usage, and more. The action is designed to be self-contained and does not rely on third-party services or dependencies.
---


Version updated for **https://github.com/RodrigoGalvao9/status-card** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/meu-status-card) to find the latest changes.

## Action Summary

The Status Card GitHub Action generates a customizable stats card for your GitHub profile using GitHub Actions. It allows users to configure the card's appearance and update frequency, with options to display various metrics such as contributions, commits, pull requests, repositories, language usage, and more. The action is designed to be self-contained and does not rely on third-party services or dependencies.

## What's Changed

## What's New

- **Automated version tags:** Added a GitHub Actions workflow to automatically create and update moving version tags (`v1` and `v1.2`) whenever a new release is published.
- **Semantic versioning:** Improved release management with support for major, minor, and patch version aliases.
- **Documentation:** Updated both READMEs with versioning instructions and usage examples.
- **Contributing guidelines:** Added a release process section to `CONTRIBUTING.md`.

## Improvements

- Prevents older releases from moving major version aliases backward.
- Ignores pre-releases and tags that do not follow the `vX.Y.Z` format.
- Protects specific version tags from accidental updates and deletion.

## Compatibility

Existing integrations using `@v1` can automatically receive compatible updates within the major version.
