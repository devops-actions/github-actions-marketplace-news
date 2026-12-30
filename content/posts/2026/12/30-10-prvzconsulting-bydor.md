---
title: Bydor Release Gate
date: 2026-12-30 10:43:35 +00:00
tags:
  - prvzconsulting
  - GitHub Actions
draft: false
repo: https://github.com/prvzconsulting/bydor
marketplace: https://github.com/marketplace/actions/bydor-release-gate
version: v1.7.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Bydor is an outside-in security and production readiness release gate GitHub Action and CLI that assesses web applications by sending requests to them, analyzing responses, and checking various properties. It identifies potential issues such as exposed sensitive information, insecure headers, and performance bottlenecks. Bydor does not modify the application or send any telemetry and can be used for both static and dynamic analysis.
---


Version updated for **https://github.com/prvzconsulting/bydor** to version **v1.7.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bydor-release-gate) to find the latest changes.

## Action Summary

Bydor is an outside-in security and production readiness release gate GitHub Action and CLI that assesses web applications by sending requests to them, analyzing responses, and checking various properties. It identifies potential issues such as exposed sensitive information, insecure headers, and performance bottlenecks. Bydor does not modify the application or send any telemetry and can be used for both static and dynamic analysis.

## What's Changed

- When a run and its baseline did not load the same pages, every report now says so.
- CORS, API and two-account problems read "not rechecked", not "not found", unless every page of the baseline was loaded again.
