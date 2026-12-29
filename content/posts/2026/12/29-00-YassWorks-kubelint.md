---
title: kubelint Kubernetes linter
date: 2026-12-29 00:31:48 +00:00
tags:
  - YassWorks
  - GitHub Actions
draft: false
repo: https://github.com/YassWorks/kubelint
marketplace: https://github.com/marketplace/actions/kubelint-kubernetes-linter
version: v0.43.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  kubelint is a fast and user-friendly linter for Kubernetes manifests. It provides a Ruff/ESLint-like experience, helping developers catch issues in YAML files without having to install additional tools. The action supports various installation methods, including local installation, Homebrew on macOS/Linux, Docker usage, and CI integration through exit codes and standard input support. It checks syntax errors, missing required fields, invalid YAML structures, and more, with configurable rules and fail thresholds for different severity levels.
---


Version updated for **https://github.com/YassWorks/kubelint** to version **v0.43.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubelint-kubernetes-linter) to find the latest changes.

## Action Summary

kubelint is a fast and user-friendly linter for Kubernetes manifests. It provides a Ruff/ESLint-like experience, helping developers catch issues in YAML files without having to install additional tools. The action supports various installation methods, including local installation, Homebrew on macOS/Linux, Docker usage, and CI integration through exit codes and standard input support. It checks syntax errors, missing required fields, invalid YAML structures, and more, with configurable rules and fail thresholds for different severity levels.

## What's Changed

## Release Notes

### Features

- add the kubelint brand (#270)
- add KL2022 writable-cgroup-mount (#265)
- add KL2021 user-namespace-proc-mount (#264)
- add KL2020 restricted-volume-type (#263)

## Install kubelint 0.43.0

### Install prebuilt binaries via shell script

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-installer.sh | sh
```

### Install prebuilt binaries via powershell script

```sh
powershell -ExecutionPolicy Bypass -c "irm https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-installer.ps1 | iex"
```

### Install prebuilt binaries via Homebrew

```sh
brew install YassWorks/tap/kubelint
```

## Download kubelint 0.43.0

|  File  | Platform | Checksum |
|--------|----------|----------|
| [kubelint-aarch64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-aarch64-apple-darwin.tar.gz) | Apple Silicon macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-aarch64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-apple-darwin.tar.gz) | Intel macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-pc-windows-msvc.zip](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-pc-windows-msvc.zip) | x64 Windows | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-pc-windows-msvc.zip.sha256) |
| [kubelint-aarch64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-aarch64-unknown-linux-musl.tar.gz) | ARM64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [kubelint-x86_64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-unknown-linux-musl.tar.gz) | x64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.43.0/kubelint-x86_64-unknown-linux-musl.tar.gz.sha256) |



