---
title: Package OpenWrt with Flippys Script
date: 2027-01-01 18:55:18 +00:00
tags:
  - ophub
  - GitHub Actions
draft: false
repo: https://github.com/ophub/flippy-openwrt-actions
marketplace: https://github.com/marketplace/actions/package-openwrt-with-flippy-s-script
version: OpenWrt_armv8_save_2027.01
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the packaging of OpenWrt firmware, providing a simple and customizable interface for developers to build images using existing scripts. It supports various devices and kernel versions while offering options to automatically update kernels based on their latest releases. The action is easy to integrate into workflows and can be customized with environment variables to tailor builds to specific requirements.
---


Version updated for **https://github.com/ophub/flippy-openwrt-actions** to version **OpenWrt_armv8_save_2027.01**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/package-openwrt-with-flippy-s-script) to find the latest changes.

## Action Summary

This GitHub Action automates the packaging of OpenWrt firmware, providing a simple and customizable interface for developers to build images using existing scripts. It supports various devices and kernel versions while offering options to automatically update kernels based on their latest releases. The action is easy to integrate into workflows and can be customized with environment variables to tailor builds to specific requirements.

## What's Changed

### OpenWrt Image Information
- Default IP: 192.168.1.1
- Default username: root
- Default password: password
- Default WIFI name: OpenWrt
- Default WIFI password: none
### Install to EMMC
- Login to OpenWrt → System → Amlogic Service → Install OpenWrt
### OpenWrt source code
- [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede)
- The OpenWrt [rootfs and kernel](https://github.com/ophub/flippy-openwrt-actions/releases/tag/OpenWrt_armv8_rootfs) files are both shared by [flippy](https://github.com/unifreq/openwrt_packit).
### OpenWrt Image Verification
- sha256sum

