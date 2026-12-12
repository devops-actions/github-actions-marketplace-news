---
title: depquiet — Verified Dependency Fix Plans
date: 2026-12-12 22:59:39 +00:00
tags:
  - samuelrojas-dev
  - GitHub Actions
draft: false
repo: https://github.com/samuelrojas-dev/depquiet
marketplace: https://github.com/marketplace/actions/depquiet-verified-dependency-fix-plans
version: v0.88.0
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  This GitHub Action automates dependency vulnerability checks and fixes. It uses `uv`, `Poetry`, or `npm` to test changes on a temporary copy of the project, providing a diff that lets the fixes install together. This helps identify and apply actionable fixes when Dependabot reports it cannot update due to pinning, parent package restrictions, or Python versions. The action is particularly useful for Python projects where the maintainer needs to understand why Dependabot can't update dependencies safely.
---


Version updated for **https://github.com/samuelrojas-dev/depquiet** to version **v0.88.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/depquiet-verified-dependency-fix-plans) to find the latest changes.

## Action Summary

This GitHub Action automates dependency vulnerability checks and fixes. It uses `uv`, `Poetry`, or `npm` to test changes on a temporary copy of the project, providing a diff that lets the fixes install together. This helps identify and apply actionable fixes when Dependabot reports it cannot update due to pinning, parent package restrictions, or Python versions. The action is particularly useful for Python projects where the maintainer needs to understand why Dependabot can't update dependencies safely.

## What's Changed

## What's Changed
* feat: flag a uv.lock that Dependabot's pip ecosystem never refreshes (0.88.0) by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/312


**Full Changelog**: https://github.com/samuelrojas-dev/depquiet/compare/v0.87.0...v0.88.0
