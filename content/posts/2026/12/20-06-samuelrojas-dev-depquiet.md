---
title: depquiet — Verified Dependency Fix Plans
date: 2026-12-20 06:58:20 +00:00
tags:
  - samuelrojas-dev
  - GitHub Actions
draft: false
repo: https://github.com/samuelrojas-dev/depquiet
marketplace: https://github.com/marketplace/actions/depquiet-verified-dependency-fix-plans
version: v0.106.33
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  **Summary:**
  
  Depquiet is a tool that automates the resolution of vulnerabilities in Python projects by simulating installation with different dependency resolvers to identify and suggest changes to resolve issues where Dependabot reports it cannot update dependencies. It helps developers check if fixes are compatible with their environment and provides detailed evidence and range checks to ensure complete vulnerability scanning.
---


Version updated for **https://github.com/samuelrojas-dev/depquiet** to version **v0.106.33**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/depquiet-verified-dependency-fix-plans) to find the latest changes.

## Action Summary

**Summary:**

Depquiet is a tool that automates the resolution of vulnerabilities in Python projects by simulating installation with different dependency resolvers to identify and suggest changes to resolve issues where Dependabot reports it cannot update dependencies. It helps developers check if fixes are compatible with their environment and provides detailed evidence and range checks to ensure complete vulnerability scanning.

## What's Changed

## What's Changed
* Record the Go vulndb copies of four corrections; study counts 23 by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/406
* Add impact.py: downloads of the releases open corrections add by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/407
* impact: wait out rate limits, read each package once, count each release once by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/408
* docs: how much the releases the late ranges leave out are used by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/409
* Add major_gap.py: rank npm ranges that start at a new major by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/410
* Correction for lodash GHSA-r5fr-rjxr-66jc, release 0.106.33 by @samuelrojas-dev in https://github.com/samuelrojas-dev/depquiet/pull/411


**Full Changelog**: https://github.com/samuelrojas-dev/depquiet/compare/v0.106.32...v0.106.33
