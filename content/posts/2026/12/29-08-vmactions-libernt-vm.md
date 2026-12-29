---
title: LiberNT-vm
date: 2026-12-29 08:34:12 +00:00
tags:
  - vmactions
  - GitHub Actions
draft: false
repo: https://github.com/vmactions/libernt-vm
marketplace: https://github.com/marketplace/actions/libernt-vm
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The LiberNT GitHub Action automates the execution of CI/CD workflows in LiberNT, a Linux-based operating system. This tool supports Ubuntu, Windows, and MacOS, but also provides support for LiberNT specifically. The action helps developers run their tests or build projects on LiberNT by automatically setting up the environment, managing dependencies, and executing commands within LiberNT's virtual machine.
---


Version updated for **https://github.com/vmactions/libernt-vm** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/libernt-vm) to find the latest changes.

## Action Summary

The LiberNT GitHub Action automates the execution of CI/CD workflows in LiberNT, a Linux-based operating system. This tool supports Ubuntu, Windows, and MacOS, but also provides support for LiberNT specifically. The action helps developers run their tests or build projects on LiberNT by automatically setting up the environment, managing dependencies, and executing commands within LiberNT's virtual machine.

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

Fixed
-----

  - Copying files back from the VM reports an archive that was cut off,
    and zeros inside a file no longer end it.
  - A file in the workspace is replaced only when its copy is complete.

Tests
-----

12 jobs passed, 6 skipped, none failed.

Pins
----

  ANYVM_VERSION    0.7.8 -> 0.8.0

Full Changelog:
https://github.com/vmactions/libernt-vm/compare/v1.0.0...v1.0.1

