---
title: Slimify Python wheels
date: 2027-01-01 11:03:29 +00:00
tags:
  - valentincalomme
  - GitHub Actions
draft: false
repo: https://github.com/valentincalomme/slimify
marketplace: https://github.com/marketplace/actions/slimify-python-wheels
version: v0.2.0
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  Slimify is a tool that helps manage and optimize Python wheels by removing unnecessary files, such as tests, C sources, and comments. It reduces the size of the wheel, allowing you to share only what's needed, while also maintaining important information like test cases and documentation. This can be particularly useful for developers who want to focus on delivering clean and optimized releases.
---


Version updated for **https://github.com/valentincalomme/slimify** to version **v0.2.0**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slimify-python-wheels) to find the latest changes.

## Action Summary

Slimify is a tool that helps manage and optimize Python wheels by removing unnecessary files, such as tests, C sources, and comments. It reduces the size of the wheel, allowing you to share only what's needed, while also maintaining important information like test cases and documentation. This can be particularly useful for developers who want to focus on delivering clean and optimized releases.

## What's Changed

### Added

- Add `slimify skill`, which writes instructions for coding agents to your project. `slimify --help` also says where they are in the package. ([#117](https://github.com/valentincalomme/slimify/pull/117))

### Fixed

- Fix patterns such as `dist/*.whl` for `slimify verify` and `slimify badge` on Windows. ([#117](https://github.com/valentincalomme/slimify/pull/117))
- Fix the removal of examples and other files from skills for coding agents that a package ships. ([#117](https://github.com/valentincalomme/slimify/pull/117))



