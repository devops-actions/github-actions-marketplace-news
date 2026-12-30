---
title: kubelint Kubernetes linter
date: 2026-12-30 10:10:51 +00:00
tags:
  - YassWorks
  - GitHub Actions
draft: false
repo: https://github.com/YassWorks/kubelint
marketplace: https://github.com/marketplace/actions/kubelint-kubernetes-linter
version: v0.45.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The kubelint action is a fast and friendly linter for Kubernetes manifests. It automates the process of checking Kubernetes YAML files for common errors, missing fields, and invalid syntax to ensure consistency and improve reliability in Kubernetes deployments. The action supports Linux/macOS installation via shell scripts or Homebrew on macOS/Linux, Docker integration, and configuration through TOML files.
---


Version updated for **https://github.com/YassWorks/kubelint** to version **v0.45.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kubelint-kubernetes-linter) to find the latest changes.

## Action Summary

The kubelint action is a fast and friendly linter for Kubernetes manifests. It automates the process of checking Kubernetes YAML files for common errors, missing fields, and invalid syntax to ensure consistency and improve reliability in Kubernetes deployments. The action supports Linux/macOS installation via shell scripts or Homebrew on macOS/Linux, Docker integration, and configuration through TOML files.

## What's Changed

## Release Notes

### Features

- add KL3008 autoscaled-replicas (#289)
- add KL3007 unmatched-service-selector (#288)
- add KL3006 blocking-disruption-budget (#287)
- add KL1014 zero-surge-and-unavailable (#280)
- add KL1013 request-limit-mismatch (#279)
- report negative resource quantities in KL1007 (#278)

### Fixes

- type a scalar by its explicit tag, as kubectl does (#285)

### Performance

- stop quadratic slowdowns on duplicate objects and \' escapes (#286)

### Other changes

- ask for code actions again when VS Code cancels the request (#282)

## Install kubelint 0.45.0

### Install prebuilt binaries via shell script

```sh
curl --proto '=https' --tlsv1.2 -LsSf https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-installer.sh | sh
```

### Install prebuilt binaries via powershell script

```sh
powershell -ExecutionPolicy Bypass -c "irm https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-installer.ps1 | iex"
```

### Install prebuilt binaries via Homebrew

```sh
brew install YassWorks/tap/kubelint
```

## Download kubelint 0.45.0

|  File  | Platform | Checksum |
|--------|----------|----------|
| [kubelint-aarch64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-apple-darwin.tar.gz) | Apple Silicon macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-apple-darwin.tar.gz.sha256) |
| [kubelint-x86_64-apple-darwin.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-apple-darwin.tar.gz) | Intel macOS | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-apple-darwin.tar.gz.sha256) |
| [kubelint-aarch64-pc-windows-msvc.zip](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-pc-windows-msvc.zip) | ARM64 Windows | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-pc-windows-msvc.zip.sha256) |
| [kubelint-x86_64-pc-windows-msvc.zip](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-pc-windows-msvc.zip) | x64 Windows | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-pc-windows-msvc.zip.sha256) |
| [kubelint-aarch64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-unknown-linux-musl.tar.gz) | ARM64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-aarch64-unknown-linux-musl.tar.gz.sha256) |
| [kubelint-x86_64-unknown-linux-musl.tar.gz](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-unknown-linux-musl.tar.gz) | x64 MUSL Linux | [checksum](https://github.com/YassWorks/kubelint/releases/download/v0.45.0/kubelint-x86_64-unknown-linux-musl.tar.gz.sha256) |



