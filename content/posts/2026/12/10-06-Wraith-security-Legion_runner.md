---
title: Legion Runner
date: 2026-12-10 06:59:39 +00:00
tags:
  - Wraith-security
  - GitHub Actions
draft: false
repo: https://github.com/Wraith-security/Legion_runner
marketplace: https://github.com/marketplace/actions/legion-runner
version: v1.3.0
dependentsNumber: "8"
actionType: Node
nodeVersion: 24
actionSummary: |
  Legion Runner hardens GitHub Actions against supply chain attacks by monitoring outbound connections, naming the processes behind them, and blocking unauthorized destinations. It captures file tampering at job start and end, ensuring that only allowed domains are used. The Action is self-contained and runs on pure Node with no vendored npm packages, using optional eBPF capture and file-integrity helpers.
---


Version updated for **https://github.com/Wraith-security/Legion_runner** to version **v1.3.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/legion-runner) to find the latest changes.

## Action Summary

Legion Runner hardens GitHub Actions against supply chain attacks by monitoring outbound connections, naming the processes behind them, and blocking unauthorized destinations. It captures file tampering at job start and end, ensuring that only allowed domains are used. The Action is self-contained and runs on pure Node with no vendored npm packages, using optional eBPF capture and file-integrity helpers.

## What's Changed

### Changed
- **arm64 machines get the agents.** `action/agents.json` pins the v1.2.4
  builds for x86_64 and arm64, so Graviton and `ubuntu-24.04-arm` jobs now run
  eBPF capture and file-integrity checks. The SHA-256 values match the
  release's own sidecar files and the downloaded binaries.
- **The Marketplace page says where the action runs.** A "Runs on" line and
  badge at the top of the README, a platform table with an x86_64 and arm64
  matrix example, and an `action.yml` description naming Linux x86_64 and arm64.
  The README's examples use `actions/checkout@v7`.

### Security
- **serde_json 1.0.157 in both lockfiles** (was 1.0.154, and 1.0.151 in
  `agent/`): RUSTSEC-2026-0649 (RawValue from a map skipped JSON validation),
  RUSTSEC-2026-0650 (stack overflow parsing untrusted input) and
  RUSTSEC-2026-0659. serde, serde_core and serde_derive move from the yanked
  1.0.229 to 1.0.230. These advisories were published after #144's checks passed
  and failed `main`, which held back this release.


