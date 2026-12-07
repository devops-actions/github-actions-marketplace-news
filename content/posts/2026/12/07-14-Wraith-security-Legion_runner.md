---
title: Legion Runner
date: 2026-12-07 14:19:29 +00:00
tags:
  - Wraith-security
  - GitHub Actions
draft: false
repo: https://github.com/Wraith-security/Legion_runner
marketplace: https://github.com/marketplace/actions/legion-runner
version: v1.2.4
dependentsNumber: "8"
actionType: Node
nodeVersion: 24
actionSummary: |
  Legion Runner hardens GitHub Actions CI against supply chain attacks by monitoring outbound connections and blocking unauthorized destinations. It records process names and detects file tampering at the job start and end. The Action runs on pure Node built-ins and has no dependencies, ensuring that nothing leaves the runner or is sent to a vendor backend.
---


Version updated for **https://github.com/Wraith-security/Legion_runner** to version **v1.2.4**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/legion-runner) to find the latest changes.

## Action Summary

Legion Runner hardens GitHub Actions CI against supply chain attacks by monitoring outbound connections and blocking unauthorized destinations. It records process names and detects file tampering at the job start and end. The Action runs on pure Node built-ins and has no dependencies, ensuring that nothing leaves the runner or is sent to a vendor backend.

## What's Changed

### Added
- **arm64 Linux.** Each release now carries arm64 builds of both agents,
  `legionr-bpf-arm64` and `legionr-fim-arm64`, cross-compiled next to the
  x86_64 ones. The action picks the build for the machine it runs on, so
  Graviton (including ECS on EC2 arm64) and GitHub's `ubuntu-24.04-arm` runners
  get eBPF capture and file-integrity checks instead of quietly running without
  them. x86_64 asset names are unchanged. `scripts/pin-agents.sh` pins the arm64
  builds when a release has them; the pins move to the first release that does.
- **arm64 PR checks.** The eBPF agent is loaded on a real arm64 kernel and
  passes the same connect and UDP checks as on x86_64 (`scripts/ebpf-smoke.sh`).
  The file-integrity self-test and the block-mode allow and deny test also run
  on arm64, the latter with an `apt-get install` under block mode.
- **A test image** (`test/container/Dockerfile`, Ubuntu 24.04 with Node 24,
  amd64 and arm64) that runs the action inside a container, as a self-hosted
  runner in an ECS task does. The new Platforms workflow runs the action smoke
  test in it on both architectures.

### Fixed
- **Block mode fails on macOS and Windows.** It used to warn and pass, so a job
  that asked for default-deny egress ran with no firewall and looked
  protected. Audit mode still only warns there. A macOS PR check holds this.
- **The apt preset covers arm64.** arm64 Ubuntu installs from
  `ports.ubuntu.com`, which the preset did not list, so `apt-get` failed under
  block mode on Graviton.
- **`legionr-fim snapshot --help`** printed nothing and wrote a snapshot to a
  file named `--help`. It now prints usage, and an unknown option is an error.

### Dependencies
- anyhow in `agent/` (#139) and the cargo minor group (#140).
- pin-project-lite 0.2.17 to 0.2.19: 0.2.17 was yanked from crates.io, which
  failed cargo-deny on `main` and held back this release.


