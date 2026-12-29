---
title: sdklens
date: 2026-12-29 10:03:01 +00:00
tags:
  - msr2604
  - GitHub Actions
draft: false
repo: https://github.com/msr2604/mobile-sdklens
marketplace: https://github.com/marketplace/actions/sdklens
version: v0.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary**: The GitHub Action `sdklens` scans Android or iOS apps to identify SDKs used, their owners, countries, settings affecting children's data, and provides a report with actionable insights. It runs locally without uploading or decrypting any data. It can be integrated into CI workflows for continuous scanning of builds.
---


Version updated for **https://github.com/msr2604/mobile-sdklens** to version **v0.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sdklens) to find the latest changes.

## Action Summary

**Summary**: The GitHub Action `sdklens` scans Android or iOS apps to identify SDKs used, their owners, countries, settings affecting children's data, and provides a report with actionable insights. It runs locally without uploading or decrypting any data. It can be integrated into CI workflows for continuous scanning of builds.

## What's Changed

Registry 2026.12.22 (254 SDKs, 1,970 facts).

### Changed

- BIGO Ads is now `review`, not `listed`: JOYY's LEI record puts its headquarters in China and
  its 2025 Form 20-F puts it in Singapore, so the two facts are marked as disagreeing.
- MMKV is now `review`, not `listed`: its only link to Tencent is a copyright line that names the
  brand ("a Tencent company"), so that fact is now low confidence.
- The release workflow publishes only a commit on `main` that passes lint, types, tests and the
  registry check.


Install: `pip install sdklens`


