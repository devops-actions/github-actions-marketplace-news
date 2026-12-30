---
title: Kontiner Deploy
date: 2026-12-30 11:05:14 +00:00
tags:
  - savana-id
  - GitHub Actions
draft: false
repo: https://github.com/savana-id/kontiner
marketplace: https://github.com/marketplace/actions/kontiner-deploy
version: v0.1.66
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Kontiner is a container orchestration platform that provides isolated applications with network security, scoped access, safe rollouts, configurations and secrets management, stateful workloads, backups, one-command upgrades, comprehensive observability, and extensibility. It integrates internal DNS, NodePort Services, Traefik Ingress, CronJobs, a private registry, GitHub Action deploys, and supports plugins for additional functionality across subnets.
---


Version updated for **https://github.com/savana-id/kontiner** to version **v0.1.66**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kontiner-deploy) to find the latest changes.

## Action Summary

Kontiner is a container orchestration platform that provides isolated applications with network security, scoped access, safe rollouts, configurations and secrets management, stateful workloads, backups, one-command upgrades, comprehensive observability, and extensibility. It integrates internal DNS, NodePort Services, Traefik Ingress, CronJobs, a private registry, GitHub Action deploys, and supports plugins for additional functionality across subnets.

## What's Changed

Install or upgrade the CLI (Linux amd64/arm64):

```sh
curl -fsSL https://github.com/savana-id/kontiner/releases/download/v0.1.66/install.sh | sh -s -- --version v0.1.66
```

See [master installation](https://github.com/savana-id/kontiner/blob/v0.1.66/README.md#1-install-the-master) for systemd hosts. The master installer also sets up the dedicated system worker on that host.

Verify manually: `sha256sum -c SHA256SUMS --ignore-missing`.
