---
title: Kontiner Deploy
date: 2026-12-31 02:50:57 +00:00
tags:
  - savana-id
  - GitHub Actions
draft: false
repo: https://github.com/savana-id/kontiner
marketplace: https://github.com/marketplace/actions/kontiner-deploy
version: v0.1.67
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Kontiner automates container orchestration by providing isolated applications with network isolation between them. It solves problems related to scoped access, safe rollouts, configs and secrets management, stateful workloads, backups, one-command upgrades, and extensibility through plugins. The action simplifies deployment using GitHub Actions for CI/CD processes.**
---


Version updated for **https://github.com/savana-id/kontiner** to version **v0.1.67**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kontiner-deploy) to find the latest changes.

## Action Summary

**Kontiner automates container orchestration by providing isolated applications with network isolation between them. It solves problems related to scoped access, safe rollouts, configs and secrets management, stateful workloads, backups, one-command upgrades, and extensibility through plugins. The action simplifies deployment using GitHub Actions for CI/CD processes.**

## What's Changed

Install or upgrade the CLI (Linux amd64/arm64):

```sh
curl -fsSL https://github.com/savana-id/kontiner/releases/download/v0.1.67/install.sh | sh -s -- --version v0.1.67
```

See [master installation](https://github.com/savana-id/kontiner/blob/v0.1.67/README.md#1-install-the-master) for systemd hosts. The master installer also sets up the dedicated system worker on that host.

Verify manually: `sha256sum -c SHA256SUMS --ignore-missing`.
