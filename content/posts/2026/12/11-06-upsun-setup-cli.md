---
title: Setup Upsun CLI
date: 2026-12-11 06:59:01 +00:00
tags:
  - upsun
  - GitHub Actions
draft: false
repo: https://github.com/upsun/setup-cli
marketplace: https://github.com/marketplace/actions/setup-upsun-cli
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action installs the Upsun CLI and adds it to the PATH for automation tasks. It supports Linux (x64, arm64), macOS, and Windows runners. The action verifies the download against checksums and attestation using gh CLI on GitHub-hosted runners, sets `UPSUN_CLI_NO_INTERACTION=1`, and allows users to specify a specific version of the CLI to install via the `version` input.
---


Version updated for **https://github.com/upsun/setup-cli** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-upsun-cli) to find the latest changes.

## Action Summary

The GitHub Action installs the Upsun CLI and adds it to the PATH for automation tasks. It supports Linux (x64, arm64), macOS, and Windows runners. The action verifies the download against checksums and attestation using gh CLI on GitHub-hosted runners, sets `UPSUN_CLI_NO_INTERACTION=1`, and allows users to specify a specific version of the CLI to install via the `version` input.

## What's Changed

First release: installs the Upsun CLI (latest by default, or the `version` input), verifies it against the release's checksums and attestation, caches it, and adds it to the `PATH`.
