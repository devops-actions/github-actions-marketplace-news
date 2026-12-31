---
title: Shipkit SDK Quality Gate
date: 2026-12-31 18:52:11 +00:00
tags:
  - useshipkit
  - GitHub Actions
draft: false
repo: https://github.com/useshipkit/shipkit-action
marketplace: https://github.com/marketplace/actions/shipkit-sdk-quality-gate
version: v1.4.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the use of the Shipkit CLI to run various quality checks and enforce best practices in Swift and Kotlin/Java projects. It supports checking API changes, enforcing SemVer bumps, guarding binary size budgets, validating iOS Privacy Manifests, and posting a sticky quality gate summary on every pull request. The action uses a universal macOS binary for execution and is designed to be completely local within the runner environment without uploading any artifacts or sources externally.
---


Version updated for **https://github.com/useshipkit/shipkit-action** to version **v1.4.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shipkit-sdk-quality-gate) to find the latest changes.

## Action Summary

This GitHub Action automates the use of the Shipkit CLI to run various quality checks and enforce best practices in Swift and Kotlin/Java projects. It supports checking API changes, enforcing SemVer bumps, guarding binary size budgets, validating iOS Privacy Manifests, and posting a sticky quality gate summary on every pull request. The action uses a universal macOS binary for execution and is designed to be completely local within the runner environment without uploading any artifacts or sources externally.

## What's Changed

Initial public release of `useshipkit/shipkit-action@v1` powered by Shipkit CLI v1.4.0 (SHA-256 verified auto-install, Swift & Kotlin/Java API Diff, SemVer enforcement, binary size budgets, Privacy Manifest validation, and two-level GFM sticky PR comments).
