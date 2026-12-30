---
title: Setup Hexaqueue Cloud Mesh
date: 2026-12-30 10:05:04 +00:00
tags:
  - TheTrueSCU
  - GitHub Actions
draft: false
repo: https://github.com/TheTrueSCU/hexaqueue
marketplace: https://github.com/marketplace/actions/setup-hexaqueue-cloud-mesh
version: v0.19.0
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  Hexaqueue is a cloud-agnostic High Performance Computing batch scheduler and distributed job orchestrator designed to simplify the management of large-scale parallel computing tasks across multiple clouds and on-premises environments. It automates various operations such as job scheduling, resource allocation, and monitoring, providing a unified interface for users and operators to manage complex HPC workflows efficiently.
---


Version updated for **https://github.com/TheTrueSCU/hexaqueue** to version **v0.19.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-hexaqueue-cloud-mesh) to find the latest changes.

## Action Summary

Hexaqueue is a cloud-agnostic High Performance Computing batch scheduler and distributed job orchestrator designed to simplify the management of large-scale parallel computing tasks across multiple clouds and on-premises environments. It automates various operations such as job scheduling, resource allocation, and monitoring, providing a unified interface for users and operators to manage complex HPC workflows efficiently.

## What's Changed


### Multi-Cloud GCP Spillover, Durable Audit Governance & Single-Loop Control Plane

* **Track D — Multi-Cloud GCP Spillover & Stack Planning (`#182`, `#314`, `#481`, `#483`–`#489`, `#492`, `#493`)**:
  * Added scale-to-zero GCP Compute Engine MIG OpenTofu module (`deploy/tofu/gcp/`), generalized `worker_bootstrap.sh`, and **ADR-015** cross-cloud architecture (Tailscale mesh, presigned CAS URLs, Spot `STOP` action, default worker port `8001`) (`#483`, `#487`).
  * Added typed `topology/` manifest model, `hq stack plan` CLI (`--diff`, `--diagram [svg|png|mmd]`), and reusable `.github/actions/stack-plan/action.yml` dogfood workflow (`#484`, `#485`).
  * Wired optional GCP spillover governor into `bootstrap.py` (`HEXAQUEUE_GCP_MIG_NAME`), propagated `HEXAQUEUE_WORKER_PROVIDER` into worker labels, and updated `GcpManagedInstanceGroupAdapter.from_credentials()` / `GcpInstancePoolAdapter.from_credentials()` to honor explicit service account JSON/file credentials and log init failures instead of suppressing them (`#486`, `#488`, `#489`).
  * Added `get_csp_icon()` lookup, per-CSP topology bounding boxes, per-CSP provisioning ghosts in both Graphviz and fallback SVG renderers, and universal connection-type edge labels (`mTLS / ADB`, `presigned URL`, `Tailscale mesh`, `Tailscale`) (`#481`, `#492`, `#493`).
* **Track C — Governance, Audit Trail & Control-Plane Reliability (`#234`, `#458`, `#459`, `#461`–`#465`, `#469`–`#474`, `#490`–`#493`)**:
  * Served control (`:8000`) and worker (`:8001`) listeners on a single uvicorn event loop, unblocked dashboard event-loop queries with bounded idle polling, and added webhook run cancellation (`#461`–`#463`).
  * Added durable boundary audit logger, `GET /v1/audit`, searchable **Audit Trail** tab, node `cordon`/`uncordon`/`drain`/`quarantine` REST & CLI commands, and job priority-bump / force-requeue controls (`#470`–`#474`).
  * Added daily redacted journald log anomaly digest via Gemini Flash (`#464`/`#465`) and performance regression guards (`#469`).
  * Fixed Oracle ADB active-lease leak on `reclaim_expired_leases()` (`#492`), added stale worker TTL pruning in `hydrate_from_store()` (`HEXAQUEUE_STALE_WORKER_TTL_SECONDS`, closes `#490`), and updated zero-cost local workstation detail drawers to show resetting heartbeat expiry with `(♥)` instead of cloud scale-down TTL labels (closes `#491`).
* **Documentation & Quality (`#476`, `#478`)**:
  * Chapterized office demo pages, consolidated guides, added GitLab Runner / Kueue WIP stubs, and addressed automated test-gap/ADR/docstring audit findings.


