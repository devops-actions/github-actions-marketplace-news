---
title: Kontiner Deploy
date: 2026-12-31 17:22:21 +00:00
tags:
  - savana-id
  - GitHub Actions
draft: false
repo: https://github.com/savana-id/kontiner
marketplace: https://github.com/marketplace/actions/kontiner-deploy
version: v0.1.79
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates container orchestration on Linux servers, providing isolated applications in Boxes with network isolation. It solves problems related to deploying, managing, and scaling containerized applications efficiently across multiple nodes. Key capabilities include safe rollouts, scoped access, configs and Secrets management, stateful workloads, host survivability, autoscaling, and scalable placement.
---


Version updated for **https://github.com/savana-id/kontiner** to version **v0.1.79**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kontiner-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates container orchestration on Linux servers, providing isolated applications in Boxes with network isolation. It solves problems related to deploying, managing, and scaling containerized applications efficiently across multiple nodes. Key capabilities include safe rollouts, scoped access, configs and Secrets management, stateful workloads, host survivability, autoscaling, and scalable placement.

## What's Changed

Install or upgrade the CLI (Linux amd64/arm64):

```sh
curl -fsSL https://github.com/savana-id/kontiner/releases/download/v0.1.79/install.sh | sh -s -- --version v0.1.79
```

See [master installation](https://github.com/savana-id/kontiner/blob/v0.1.79/README.md#1-install-the-master) for systemd hosts. The master installer also sets up the dedicated system worker on that host.

Verify manually: `sha256sum -c SHA256SUMS --ignore-missing`.
