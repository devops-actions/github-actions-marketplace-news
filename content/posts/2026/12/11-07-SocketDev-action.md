---
title: Socket Security (Action)
date: 2026-12-11 07:05:18 +00:00
tags:
  - SocketDev
  - GitHub Actions
draft: false
repo: https://github.com/SocketDev/action
marketplace: https://github.com/marketplace/actions/socket-security-action
version: v1.4.0
dependentsNumber: "527"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the installation of Socket Firewall, which helps secure GitHub workflows against security vulnerabilities by analyzing dependencies and software configurations. It supports multiple modes such as Free and Enterprise editions, allowing users to choose the appropriate level of protection based on their needs. The action is designed to be pinned at an immutable commit SHA for enhanced supply-chain security while providing clear documentation on inputs, outputs, and supported features.
---


Version updated for **https://github.com/SocketDev/action** to version **v1.4.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **527** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/socket-security-action) to find the latest changes.

## Action Summary

This GitHub Action automates the installation of Socket Firewall, which helps secure GitHub workflows against security vulnerabilities by analyzing dependencies and software configurations. It supports multiple modes such as Free and Enterprise editions, allowing users to choose the appropriate level of protection based on their needs. The action is designed to be pinned at an immutable commit SHA for enhanced supply-chain security while providing clear documentation on inputs, outputs, and supported features.

## What's Changed

## What's Changed
* Support Windows ARM64 runners by @bergenhem in https://github.com/SocketDev/action/pull/13
* Route supported package-manager commands through Socket Firewall by default. Set `shims: 'false'` to call `sfw` yourself by @jdalton in https://github.com/SocketDev/action/commit/bad87d68f704007a74ad5b9393c1a72c250234b9
* Verify downloaded `socket-patch` archives against their SHA-256 checksums before unpacking them by @jdalton in https://github.com/SocketDev/action/commit/be1f253a41351d59095f8d7f1425985097dd1054
* Retry Firewall downloads after temporary failures by @ruxandrafed in https://github.com/SocketDev/action/pull/17
* Let Firewall Free switch between GitHub and Socket’s download mirror by @juliangruber in https://github.com/SocketDev/action/pull/18
* Fix Firewall commands in Windows shells by caching the binary as `sfw.exe` by @juliangruber in https://github.com/SocketDev/action/pull/24
* Install checksum-pinned Firewall `v1.16.1` by default. If your workflow pins an older version, remove `firewall-version` or set it to `'1.16.1'` by @Andre153 in https://github.com/SocketDev/action/pull/31

## New Contributors
* @bergenhem made their first contribution in https://github.com/SocketDev/action/pull/13
* @jdalton made their first contribution in https://github.com/SocketDev/action/pull/14
* @ruxandrafed made their first contribution in https://github.com/SocketDev/action/pull/17
* @Andre153 made their first contribution in https://github.com/SocketDev/action/pull/31

**Full Changelog**: https://github.com/SocketDev/action/compare/v1.3.2...v1.4.0
