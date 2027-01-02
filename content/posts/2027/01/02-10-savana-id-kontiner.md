---
title: "Kontiner Deploy"
date: 2027-01-02 10:11:51 +00:00
tags:
  - "savana-id"
  - GitHub Actions
draft: false
repo: "https://github.com/savana-id/kontiner"
marketplace: "https://github.com/marketplace/actions/kontiner-deploy"
version: "v0.1.86"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Kontiner is a container orchestration tool designed to run OCI containers on Linux, providing isolated applications, scoped access, safe rollouts, configs and secrets management, stateful workloads with fencing, resilience to host loss, scaling and limits options, placement flexibility, automated backups, one-command upgrades, and extensive observability features. It includes built-in plugins for additional functionality and works across subnets with direct routing or router-joined IP-in-IP connections."
---


Version updated for **https://github.com/savana-id/kontiner** to version **v0.1.86**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kontiner-deploy) to find the latest changes.

## Action Summary

Kontiner is a container orchestration tool designed to run OCI containers on Linux, providing isolated applications, scoped access, safe rollouts, configs and secrets management, stateful workloads with fencing, resilience to host loss, scaling and limits options, placement flexibility, automated backups, one-command upgrades, and extensive observability features. It includes built-in plugins for additional functionality and works across subnets with direct routing or router-joined IP-in-IP connections.

## What's Changed

Install or upgrade the CLI (Linux amd64/arm64):

```sh
curl -fsSL https://github.com/kontiner/kontiner/releases/download/v0.1.86/install.sh | sh -s -- --version v0.1.86
```

See [master installation](https://github.com/kontiner/kontiner/blob/v0.1.86/README.md#1-install-the-master) for systemd hosts. The master installer also sets up the dedicated system worker on that host.

Verify manually: `sha256sum -c SHA256SUMS --ignore-missing`.
