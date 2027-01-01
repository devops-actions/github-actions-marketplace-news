---
title: Install Verilator
date: 2027-01-01 10:06:02 +00:00
tags:
  - ktbarrett
  - GitHub Actions
draft: false
repo: https://github.com/ktbarrett/setup-verilator
marketplace: https://github.com/marketplace/actions/install-verilator
version: v0.1.3
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  This GitHub Action installs a specific version of Verilator in a GitHub Actions environment. It automates the process of downloading, building, and installing Verilator, including handling nightly builds and prebuilt packages when available. The action supports various platforms, including macOS and Ubuntu, and provides options for installing dependencies and controlling parallel compilation jobs. It also outputs detailed information about the installation process, which can be used by subsequent steps in a workflow to manage Verilator effectively.
---


Version updated for **https://github.com/ktbarrett/setup-verilator** to version **v0.1.3**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/install-verilator) to find the latest changes.

## Action Summary

This GitHub Action installs a specific version of Verilator in a GitHub Actions environment. It automates the process of downloading, building, and installing Verilator, including handling nightly builds and prebuilt packages when available. The action supports various platforms, including macOS and Ubuntu, and provides options for installing dependencies and controlling parallel compilation jobs. It also outputs detailed information about the installation process, which can be used by subsequent steps in a workflow to manage Verilator effectively.

## What's Changed

- Bump actions/setup-python from 7.0.0 to 7.1.0 (f8ab393)
- Remove Linux ARM support (2ab8807)
- Remove macos-14 runner (6dcbf87)
- Install LZ4 automatically (6217613)
- Fix support for building from master (16f13f6)
- Fix issue with older versions of Verilator and mixing up flex paths (2c87cbb)
- Rename action from 'Setup Verilator' to 'Install Verilator' (967b1ba)
- Add license file (486b7f0)
- Initial commit (3e8b4b0)
