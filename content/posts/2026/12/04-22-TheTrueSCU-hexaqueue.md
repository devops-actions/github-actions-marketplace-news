---
title: Setup Hexaqueue Cloud Mesh
date: 2026-12-04 22:38:09 +00:00
tags:
  - TheTrueSCU
  - GitHub Actions
draft: false
repo: https://github.com/TheTrueSCU/hexaqueue
marketplace: https://github.com/marketplace/actions/setup-hexaqueue-cloud-mesh
version: v0.13.0
dependentsNumber: "3"
actionType: Node
nodeVersion: 20
actionSummary: |
  Hexaqueue is an open-source cloud-agnostic HPC batch scheduler and distributed job orchestrator that automates the management of high-performance computing tasks across various platforms. It solves problems related to scheduling, monitoring, and orchestration in a heterogenous environment, providing features such as HA control planes, autoscaling, and integration with popular CI/CD tools like GitHub Actions.
---


Version updated for **https://github.com/TheTrueSCU/hexaqueue** to version **v0.13.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-hexaqueue-cloud-mesh) to find the latest changes.

## Action Summary

Hexaqueue is an open-source cloud-agnostic HPC batch scheduler and distributed job orchestrator that automates the management of high-performance computing tasks across various platforms. It solves problems related to scheduling, monitoring, and orchestration in a heterogenous environment, providing features such as HA control planes, autoscaling, and integration with popular CI/CD tools like GitHub Actions.

## What's Changed

- chore(release): cut v0.13.0 (#267) (38da052)
- build(deps): bump the workspace-deps group across 1 directory with 23 updates (#265) (189cd7e)
- feat(ci): defer PR duration comment to ci-finalize in async mode + E2E verification (#266) (1ca3412)
- chore(ci): adopt hexaqual 0.14.0, move resolve_mode into action.yml, and verify async CI (#264) (857775c)
- feat(ci): marketplace action, job deadlines, async callbacks, and workflow tests (#263) (91cefe2)
- feat(settings): add ClusterSettingsPort with precedence and secret hygiene (#261) (#262) (0dd170c)
- fix(dashboard): prevent 2s polling flicker on Active Nodes and Fair-Share tabs (#259) (bd48b52)
- ci(workflows): add RBAC-safe PR label overrides and action local-only input (#256) (#258) (d63e5fd)
- feat(dashboard): add worker idle TTL and burst-pool scaling observability (#250) (c29c416)
- chore(oci): replace NAT Gateway with ephemeral public IPs + strict NSG (#249) (c85f13b)
