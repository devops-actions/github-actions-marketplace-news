---
title: upload-google-play-console
date: 2026-12-08 14:48:31 +00:00
tags:
  - RageAgainstThePixel
  - GitHub Actions
draft: false
repo: https://github.com/RageAgainstThePixel/upload-google-play-console
marketplace: https://github.com/marketplace/actions/upload-google-play-console
version: v2.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of uploading Android APKs and build metadata to the Google Play Console, specifically tailored for Unity Game Engine builds. It handles authentication via Workload Identity Federation with a Service Account or manual credentials file upload, ensuring seamless integration into CI/CD workflows. The action supports setting release name, track, status, user fraction, in-app update priority, additional store listing metadata, and changes not sent for review, making it versatile for various app deployment scenarios.
---


Version updated for **https://github.com/RageAgainstThePixel/upload-google-play-console** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/upload-google-play-console) to find the latest changes.

## Action Summary

This GitHub Action automates the process of uploading Android APKs and build metadata to the Google Play Console, specifically tailored for Unity Game Engine builds. It handles authentication via Workload Identity Federation with a Service Account or manual credentials file upload, ensuring seamless integration into CI/CD workflows. The action supports setting release name, track, status, user fraction, in-app update priority, additional store listing metadata, and changes not sent for review, making it versatile for various app deployment scenarios.

## What's Changed

## What's Changed
* upload-google-play-console@v2.0.0 by @StephenHodgson in https://github.com/RageAgainstThePixel/upload-google-play-console/pull/12
  - upgrade to node24
  - report upload progress
  - fail the release on expansion file, symbol, listing and image upload errors
  - accept main.* and unity <name>.main.obb expansion files, and their patch forms
  - validate user-fraction and in-app-update-priority strictly
  - read the apk package name from aapt2 badging output
  - use the newest build-tools and bundletool
  - remove unused listing.images from the metadata schema
  - bump deps

**Full Changelog**: https://github.com/RageAgainstThePixel/upload-google-play-console/compare/v1.0.6...v2.0.0

