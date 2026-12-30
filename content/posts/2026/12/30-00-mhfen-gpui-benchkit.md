---
title: gpui-benchkit compare
date: 2026-12-30 00:36:07 +00:00
tags:
  - mhfen
  - GitHub Actions
draft: false
repo: https://github.com/mhfen/gpui-benchkit
marketplace: https://github.com/marketplace/actions/gpui-benchkit-compare
version: v0.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  **Summary:**
  
  The `gpui-benchkit` GitHub Action measures the rendering performance of a GPUI app, providing benchmark results and comparing them to baseline configurations. It helps developers optimize their applications by identifying slow frames, excessive allocations, and inefficiencies in scene updates and frame cadences. The action automates the setup and execution of benchmarks, facilitating continuous monitoring and improvement of application performance.
---


Version updated for **https://github.com/mhfen/gpui-benchkit** to version **v0.4.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gpui-benchkit-compare) to find the latest changes.

## Action Summary

**Summary:**

The `gpui-benchkit` GitHub Action measures the rendering performance of a GPUI app, providing benchmark results and comparing them to baseline configurations. It helps developers optimize their applications by identifying slow frames, excessive allocations, and inefficiencies in scene updates and frame cadences. The action automates the setup and execution of benchmarks, facilitating continuous monitoring and improvement of application performance.

## What's Changed

**gpui_benchkit_overlay** (new): a dev-only floating window beside your running app showing live FPS, frame-time split, scene counts and memory. It redraws only itself, so the app window never redraws for it. See the README's "Live overlay" section.

**Added**
- `scene` feature: `SceneStats` and batch checks without the headless platform.
- `report` records `machine.gpu`; `compare` refuses a GPU mismatch (`--force` overrides).
- `doctor` Linux checks for Vulkan and display features.

**Changed**
- `compare` shows a metric or scenario present only in the new results as `new`, ungated. Upgrading no longer requires a fresh baseline.

Upgrade: `gpui_benchkit = "0.4"`, `cargo install gpui_benchkit_cli --version =0.4.0`, `uses: mhfen/gpui-benchkit@v0.4.0`.

