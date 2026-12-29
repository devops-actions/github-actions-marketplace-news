---
title: HyprBSD-vm
date: 2026-12-29 04:00:38 +00:00
tags:
  - vmactions
  - GitHub Actions
draft: false
repo: https://github.com/vmactions/hyprbsd-vm
marketplace: https://github.com/marketplace/actions/hyprbsd-vm
version: v1.0.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the execution of CI/CD pipelines on HyprBSD. It allows developers to run tests or build projects directly on HyprBSD, addressing the limitation of the official Ubuntu, Windows, and MacOS support in GitHub Actions workflows.
---


Version updated for **https://github.com/vmactions/hyprbsd-vm** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hyprbsd-vm) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of CI/CD pipelines on HyprBSD. It allows developers to run tests or build projects directly on HyprBSD, addressing the limitation of the official Ubuntu, Windows, and MacOS support in GitHub Actions workflows.

## What's Changed

new dns-server input

New input: dns-server
---------------------

The VM uses these DNS servers (IPv4, one per line) instead of the DNS
server of the runner:

  dns-server: |
    1.1.1.1
    8.8.8.8

A reboot inside the VM brings back the default.

Tests
-----

20 jobs passed, 1 skipped, none failed.
Runners: ubuntu-26.04.

Pins
----

  ANYVM_VERSION    0.7.9 -> 0.8.0

Full Changelog:
https://github.com/vmactions/hyprbsd-vm/compare/v1.0.1...v1.0.2

