---
title: kubelint Kubernetes linter
date: 2026-12-07 14:16:34 +00:00
tags:
  - YassWorks
  - GitHub Actions
draft: false
repo: https://github.com/YassWorks/kubelint
marketplace: https://github.com/marketplace/actions/kubelint-kubernetes-linter
version: v0.24.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  kubelint is a fast, friendly linter for Kubernetes manifests that provides Ruff/ESLint-like experience. It solves the problem of automating linting of Kubernetes YAML files and offers features such as search through directories, handle `.gitignore`, skip hidden files, ignore invalid YAML, and support custom configurations.
---


Version updated for **https://github.com/YassWorks/kubelint** to version **v0.24.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubelint-kubernetes-linter) to find the latest changes.

## Action Summary

kubelint is a fast, friendly linter for Kubernetes manifests that provides Ruff/ESLint-like experience. It solves the problem of automating linting of Kubernetes YAML files and offers features such as search through directories, handle `.gitignore`, skip hidden files, ignore invalid YAML, and support custom configurations.

## What's Changed

## Release Notes

### Features

- add KL1106 invalid-enum-value (#165)
- extend KL1103 to Services, Jobs, CronJobs, autoscalers and pod containers (#163)
- add KL1103 missing-required-field (#162)

## Install kubelint 0.24.0

### Install prebuilt binaries via shell script

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-installer.sh | sh
```

### Install prebuilt binaries via powershell script

```sh
powershell -ExecutionPolicy Bypass -c "irm https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-installer.ps1 | iex"
```

### Install prebuilt binaries via Homebrew

```sh
brew install YassWorks/tap/kubelint
```

## Download kubelint 0.24.0

|  File  | Platform | Checksum |
|--------|----------|----------|
| [kubelint-aarch64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-aarch64-apple-darwin.tar.gz) | Apple Silicon macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-aarch64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-apple-darwin.tar.gz) | Intel macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-pc-windows-msvc.zip](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-pc-windows-msvc.zip) | x64 Windows | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-pc-windows-msvc.zip.sha256) |
| [kubelint-aarch64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-aarch64-unknown-linux-musl.tar.gz) | ARM64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [kubelint-x86_64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-unknown-linux-musl.tar.gz) | x64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.24.0/kubelint-x86_64-unknown-linux-musl.tar.gz.sha256) |



