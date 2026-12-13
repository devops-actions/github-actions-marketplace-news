---
title: WorldFlux Safety Gate
date: 2026-12-13 14:40:33 +00:00
tags:
  - worldflux
  - GitHub Actions
draft: false
repo: https://github.com/worldflux/safety-gate-action
marketplace: https://github.com/marketplace/actions/worldflux-safety-gate
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the verification of WorldFlux safety gates, using the `worldflux-cli` tool. It supports various modes including audit, diff, batch, gate, mod-gate, and onnx-budget checks. The action is designed to run offline on standard CPU runners without uploading telemetry data.
---


Version updated for **https://github.com/worldflux/safety-gate-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/worldflux-safety-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the verification of WorldFlux safety gates, using the `worldflux-cli` tool. It supports various modes including audit, diff, batch, gate, mod-gate, and onnx-budget checks. The action is designed to run offline on standard CPU runners without uploading telemetry data.

## What's Changed

Syncs `worldflux/safety-gate-action` to `worldflux-cli` v2.5.0 (Apache-2.0) on PyPI.

Changes:
- Adds `curate`, `chunk-audit`, and `sim-check` execution modes alongside `audit`, `diff`, `batch`, `gate`, `mod-gate`, and `onnx-budget`.
- Adds `chunk-size`, `k-iqr`, `sim-target`, and `sim-onnx` action inputs.
- Bumps fallback PyPI install floor to `worldflux-cli>=2.5.0` and updates Marketplace branding and README examples.

