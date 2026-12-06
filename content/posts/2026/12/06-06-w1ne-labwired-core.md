---
title: LabWired Circuit & Firmware Verification
date: 2026-12-06 06:25:15 +00:00
tags:
  - w1ne
  - GitHub Actions
draft: false
repo: https://github.com/w1ne/labwired-core
marketplace: https://github.com/marketplace/actions/labwired-circuit-firmware-verification
version: firmware-demos-v27
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The action runs unmodified ARM, RISC-V, and Xtensa firmware against modeled silicon, circuits, and boards directly in the browser or terminal. It automates testing and validation of hardware targets by simulating real firmware on simulated silicon environments. The key capabilities include:
  
  1. Running firmware on live hardware without requiring an account or installation.
  2. Providing 1-click access to demo labs with pre-configured firmware.
  3. Simulating complex hardware configurations and verifying firmware correctness.
  4. Automating testing of various hardware components, including peripherals and connectivity interfaces.
---


Version updated for **https://github.com/w1ne/labwired-core** to version **firmware-demos-v27**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/labwired-circuit-firmware-verification) to find the latest changes.

## Action Summary

The action runs unmodified ARM, RISC-V, and Xtensa firmware against modeled silicon, circuits, and boards directly in the browser or terminal. It automates testing and validation of hardware targets by simulating real firmware on simulated silicon environments. The key capabilities include:

1. Running firmware on live hardware without requiring an account or installation.
2. Providing 1-click access to demo labs with pre-configured firmware.
3. Simulating complex hardware configurations and verifying firmware correctness.
4. Automating testing of various hardware components, including peripherals and connectivity interfaces.

## What's Changed

Playground demo firmware release v27.

The IO-Link DIDO firmware was rebuilt with `packages/playground/scripts/build-demo-firmware.sh` from the app-pinned LabWired Core source commit `8f1b98064adaa5714d861d105f6614e4446b82c8` using pinned `iolinki` and STM32CubeL4 inputs.

- `demo-iolink-dido.elf`: SHA-256 `f7e0152524a1568d28afc2cf1a7e150aff6ef8dc02f668dceb71daad8c61cc10`, 42,240 bytes.
- The exact stripped ELF passed `native_master_reaches_operate_with_green_ck_and_real_pd` on core PR #2258 head `b7fb7ab8b91ea5521f6b36a3afcb17a1bcea064e`, reaching `STATE=04 OPERATE PD=A5`.
- The other 104 firmware assets are carried forward byte-for-byte from `firmware-demos-v26`.
- `demo-firmware-provenance.json` records the builder output and toolchain.

