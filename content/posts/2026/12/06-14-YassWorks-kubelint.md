---
title: kubelint Kubernetes linter
date: 2026-12-06 14:30:23 +00:00
tags:
  - YassWorks
  - GitHub Actions
draft: false
repo: https://github.com/YassWorks/kubelint
marketplace: https://github.com/marketplace/actions/kubelint-kubernetes-linter
version: v0.23.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The kubelint action is a fast, friendly linter for Kubernetes manifests. It automates the checking of Kubernetes YAML files for correctness and security issues by leveraging the Ruff/ESLint experience. The key capabilities include:
  
  - Installing on Linux/macOS or Windows
  - Linting all `.yaml` and `.yml` files in a directory and its subdirectories, excluding hidden files and symbolic links
  - Checking for missing `kind`, `apiVersion`, invalid YAML syntax, and other issues
  - Providing detailed error messages with help and note options for each issue found
  - Running as a CI gate to ensure Kubernetes manifests are free of errors
  - Configurable via TOML file for selecting rules, ignoring certain issues, and setting the fail threshold
---


Version updated for **https://github.com/YassWorks/kubelint** to version **v0.23.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubelint-kubernetes-linter) to find the latest changes.

## Action Summary

The kubelint action is a fast, friendly linter for Kubernetes manifests. It automates the checking of Kubernetes YAML files for correctness and security issues by leveraging the Ruff/ESLint experience. The key capabilities include:

- Installing on Linux/macOS or Windows
- Linting all `.yaml` and `.yml` files in a directory and its subdirectories, excluding hidden files and symbolic links
- Checking for missing `kind`, `apiVersion`, invalid YAML syntax, and other issues
- Providing detailed error messages with help and note options for each issue found
- Running as a CI gate to ensure Kubernetes manifests are free of errors
- Configurable via TOML file for selecting rules, ignoring certain issues, and setting the fail threshold

## What's Changed

## Release Notes

### Features

- add KL1102 invalid-field-type (#159)
- add KL1101 unknown-field (#158)
- add the span-aware schema validator (#157)

### Other changes

- check the syntax rules against how kubectl reads the YAML (#155)
- check that the server accepts every KL2008, KL2009 and reliability case (#154)
- check KL1004 against the API server with real requests (#153)

## Install kubelint 0.23.0

### Install prebuilt binaries via shell script

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-installer.sh | sh
```

### Install prebuilt binaries via powershell script

```sh
powershell -ExecutionPolicy Bypass -c "irm https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-installer.ps1 | iex"
```

### Install prebuilt binaries via Homebrew

```sh
brew install YassWorks/tap/kubelint
```

## Download kubelint 0.23.0

|  File  | Platform | Checksum |
|--------|----------|----------|
| [kubelint-aarch64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-aarch64-apple-darwin.tar.gz) | Apple Silicon macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-aarch64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-apple-darwin.tar.gz) | Intel macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-pc-windows-msvc.zip](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-pc-windows-msvc.zip) | x64 Windows | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-pc-windows-msvc.zip.sha256) |
| [kubelint-aarch64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-aarch64-unknown-linux-musl.tar.gz) | ARM64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [kubelint-x86_64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-unknown-linux-musl.tar.gz) | x64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.23.0/kubelint-x86_64-unknown-linux-musl.tar.gz.sha256) |



