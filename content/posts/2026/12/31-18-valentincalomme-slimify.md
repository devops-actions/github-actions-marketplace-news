---
title: Slimify Python wheels
date: 2026-12-31 18:40:25 +00:00
tags:
  - valentincalomme
  - GitHub Actions
draft: false
repo: https://github.com/valentincalomme/slimify
marketplace: https://github.com/marketplace/actions/slimify-python-wheels
version: v0.1.1
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  Slimify is a Python tool that helps reduce the size of Python wheels by removing unnecessary files, comments, and docstrings. It automates tasks such as identifying and removing tests, metadata, and other elements that are not essential to package functionality, thereby creating smaller, more efficient wheels. This is particularly useful for sharing packages where only core code and metadata are necessary.
---


Version updated for **https://github.com/valentincalomme/slimify** to version **v0.1.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slimify-python-wheels) to find the latest changes.

## Action Summary

Slimify is a Python tool that helps reduce the size of Python wheels by removing unnecessary files, comments, and docstrings. It automates tasks such as identifying and removing tests, metadata, and other elements that are not essential to package functionality, thereby creating smaller, more efficient wheels. This is particularly useful for sharing packages where only core code and metadata are necessary.

## What's Changed

The first final version. This part has what is new since 0.1.0rc3. The parts about the trial versions in the [changelog](https://github.com/valentincalomme/slimify/blob/main/CHANGELOG.md) describe the rest of what slimify can do. There is no 0.1.0, because PyPI doesn't accept that number for slimify any more.

### Added

- Add `.config/slimify.toml` and other places of mise to where slimify looks for settings, and the input `config` to the GitHub Action for a file elsewhere. As in mise, `.slimify.toml` now wins over `slimify.toml`. ([#112](https://github.com/valentincalomme/slimify/pull/112))
- Add `slimify check --slim`, which checks a wheel as it will be after slimming. The hook takes it with `args: [--slim]`. ([#112](https://github.com/valentincalomme/slimify/pull/112))
- Add `slimify slim --summary FILE`, which adds a table with the old and new sizes to a file. The GitHub Action shows it in the summary of the run. ([#112](https://github.com/valentincalomme/slimify/pull/112))

### Changed

- Show in `slimify config` which values each setting replaces, and warn about settings files that are ignored because another one comes first. ([#112](https://github.com/valentincalomme/slimify/pull/112))
- List the unnecessary files in `slimify check`, and show every setting in the log of the GitHub Action. ([#112](https://github.com/valentincalomme/slimify/pull/112))



