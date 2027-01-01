---
title: Kontiner Deploy
date: 2027-01-01 11:13:48 +00:00
tags:
  - savana-id
  - GitHub Actions
draft: false
repo: https://github.com/savana-id/kontiner
marketplace: https://github.com/marketplace/actions/kontiner-deploy
version: v0.1.84
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Kontiner is a lightweight container orchestration solution designed for Linux systems, offering isolated applications, scoped access, safe rollouts, configurations and secrets management, stateful workloads with Btrfs volumes, high availability, scaling controls, placement options, backups, and upgrades. It includes comprehensive monitoring and observability features, as well as an integrated GitHub Action for automated deploys.
---


Version updated for **https://github.com/savana-id/kontiner** to version **v0.1.84**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kontiner-deploy) to find the latest changes.

## Action Summary

Kontiner is a lightweight container orchestration solution designed for Linux systems, offering isolated applications, scoped access, safe rollouts, configurations and secrets management, stateful workloads with Btrfs volumes, high availability, scaling controls, placement options, backups, and upgrades. It includes comprehensive monitoring and observability features, as well as an integrated GitHub Action for automated deploys.

## What's Changed

Install or upgrade the CLI (Linux amd64/arm64):

```sh
curl -fsSL https://github.com/savana-id/kontiner/releases/download/v0.1.84/install.sh | sh -s -- --version v0.1.84
```

See [master installation](https://github.com/savana-id/kontiner/blob/v0.1.84/README.md#1-install-the-master) for systemd hosts. The master installer also sets up the dedicated system worker on that host.

Verify manually: `sha256sum -c SHA256SUMS --ignore-missing`.
