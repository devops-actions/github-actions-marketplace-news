---
title: ASODock Fastlane Rank Check
date: 2026-12-29 10:36:57 +00:00
tags:
  - ichbinhyeok
  - GitHub Actions
draft: false
repo: https://github.com/ichbinhyeok/asodock-fastlane-rank-check
marketplace: https://github.com/marketplace/actions/asodock-fastlane-rank-check
version: v1.2.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action checks if an iOS app's keywords remain covered after a pull request update, using ASODock to verify real-time App Store rankings. It helps maintain keyword coverage and provides immediate feedback on changes. The action automates the review process by comparing current listings against previous versions without requiring Apple credentials or Fastlane installations.
---


Version updated for **https://github.com/ichbinhyeok/asodock-fastlane-rank-check** to version **v1.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/asodock-fastlane-rank-check) to find the latest changes.

## Action Summary

This GitHub Action checks if an iOS app's keywords remain covered after a pull request update, using ASODock to verify real-time App Store rankings. It helps maintain keyword coverage and provides immediate feedback on changes. The action automates the review process by comparing current listings against previous versions without requiring Apple credentials or Fastlane installations.

## What's Changed

## Verify the files behind your first keyword check

The manual setup summary now lists the exact Fastlane files used for the title, subtitle and keywords. Spot a fallback to `default/` before trusting coverage in a localized listing. The bundled setup workflow runs read-only and the checker subprocess no longer inherits the optional comment token.

[Copy the one-file workflow](https://github.com/ichbinhyeok/asodock-fastlane-rank-check/blob/v1.2.1/README.md#install) and replace the example iOS app ID, storefront and public phrase. Use **Run workflow** to check coverage offline. On a metadata PR, the action looks up the App Store position only for phrases that lose a word.

The existing scope file and optional same-repository bot comment are supported. Per-keyword recheck links remain off by default. [See a sample PR report](https://github.com/ichbinhyeok/asodock-fastlane-rank-check/pull/1#issuecomment-8172934889).

