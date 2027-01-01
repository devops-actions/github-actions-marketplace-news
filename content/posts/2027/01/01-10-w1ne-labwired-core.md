---
title: LabWired Circuit & Firmware Verification
date: 2027-01-01 10:37:56 +00:00
tags:
  - w1ne
  - GitHub Actions
draft: false
repo: https://github.com/w1ne/labwired-core
marketplace: https://github.com/marketplace/actions/labwired-circuit-firmware-verification
version: v0.29.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The LabWired Core GitHub Action allows developers to run unmodified ARM, RISC-V, and Xtensa firmware against modeled silicon, circuits, and boards directly in their browser or CI environment. It automates the testing of firmware on virtual models, providing detailed performance metrics such as execution speed and error rates. This action helps in verifying the functionality of hardware designs before physical implementation, ensuring compatibility and reliability.
---


Version updated for **https://github.com/w1ne/labwired-core** to version **v0.29.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/labwired-circuit-firmware-verification) to find the latest changes.

## Action Summary

The LabWired Core GitHub Action allows developers to run unmodified ARM, RISC-V, and Xtensa firmware against modeled silicon, circuits, and boards directly in their browser or CI environment. It automates the testing of firmware on virtual models, providing detailed performance metrics such as execution speed and error rates. This action helps in verifying the functionality of hardware designs before physical implementation, ensuring compatibility and reliability.

## What's Changed

**Breaking change for Flex users.** Core now runs instruction-level firmware.
The CPU-free Flex runtime, `flex-host`, Rust Flex modules, `WasmFlexRuntime`
and `wasm_block` execution are no longer included. Keep those workflows on
v0.28.0 until you have migrated them. FlexCAN remains available.

Replay a CAN recording with a DBC file, run two firmware images on shared
hardware, or reproduce a packet loss with a fixed seed.

Features:

- Decode DBC signals from recordings, candump and UART input. Native replay
  and live WebAssembly traces expose decoded values.
- Exercise STM32H743/H753 FDCAN message RAM and Ethernet descriptor DMA.
  Connect S32K3 FlexCAN mailboxes to the shared CAN bus.
- Run STM32H747 and i.MX RT1176 firmware with secondary-core startup,
  shared memory and inter-core signaling. The RT1176 model includes an
  optional shared RPMsg SRAM window.
- Enumerate an STM32L476 CDC/HID device and test it over loopback USB/IP.
- Exchange legacy BLE advertisements between Nordic and ESP32-C3 guests,
  export PCAP, and replay loss. Exercise clock drift, outages and synchronized
  IEEE 802.15.4 traffic. See the [OpenThread pair](https://github.com/w1ne/labwired-core/tree/v0.29.0/tools/openthread-pair).
- Run selected DMA, pooling, elementwise and pointwise operations on the
  Ethos-U55 and U85 models. Supported layouts and quantization vary by device.

Improvements:

- Synchronized radio bursts skip queue sorting until a frame can end. A
  cancellation updates that boundary. Decided frames are scanned only when
  their time range can overlap a new transmission.
- EFR32MG22, MG24 and MG26 startup now includes radio RAM, mailbox interrupts,
  frame controls and protocol timer configuration.

Fixes:

- Restore SysTick on eight Cortex-M configurations. The RP2040 clock fixture
  now powers up the system PLL before checking lock. STM32L476 USB retains
  PHY control and clock requests without simulating clock gating.
- Cortex-M instruction fetch faults now reach the guest fault handler more precisely.
- Nordic BLE advertisements use the corrected wire order. Recheck saved
  packet expectations against the new traces.
- SPI devices that select their interface on a rising chip-select edge no
  longer select SPI on a repeated high level during startup.

## Scope and upgrade checks

These are simulator results. EFR32 radio initialization and SiXG301 radio
operation remain incomplete. Timer configuration does not generate RF events.
The BMA400 model handles commanded reset, but one failed power-up trace still
does not match. Accelerator support covers specific operators and shapes.
Rebuild Rust dependents and check fault handlers, packet traces and startup
tests before adopting the new version.

## Install after publication

On Linux or macOS run

```sh
curl -fsSL https://labwired.com/install.sh | LABWIRED_VERSION=v0.29.0 sh
labwired --version
```

For Python use `python -m pip install 'labwired[test]==0.29.0'`.

[Changelog](https://github.com/w1ne/labwired-core/blob/v0.29.0/CHANGELOG.md) ·
[Changes since v0.28.0](https://github.com/w1ne/labwired-core/compare/v0.28.0...v0.29.0)

