---
title: Pulspeed Performance Scan
date: 2026-12-29 11:30:40 +00:00
tags:
  - pulspeed
  - GitHub Actions
draft: false
repo: https://github.com/pulspeed/scan-action
marketplace: https://github.com/marketplace/actions/pulspeed-performance-scan
version: v1.0.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Pulspeed Scan Action is an automated tool for performance scanning websites using Pulspeed, a third-party service. It allows users to run scans in CI/CD pipelines and optionally fail the build if performance budgets are not met. The action supports both mobile and desktop strategies and provides outputs on various performance metrics such as FCP, LCP, TBT, TTFB, CLS, snapshot ID, and site ID. Users can set up the action by creating a Pulspeed API token and adding it to their GitHub repository secrets.
---


Version updated for **https://github.com/pulspeed/scan-action** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pulspeed-performance-scan) to find the latest changes.

## Action Summary

The Pulspeed Scan Action is an automated tool for performance scanning websites using Pulspeed, a third-party service. It allows users to run scans in CI/CD pipelines and optionally fail the build if performance budgets are not met. The action supports both mobile and desktop strategies and provides outputs on various performance metrics such as FCP, LCP, TBT, TTFB, CLS, snapshot ID, and site ID. Users can set up the action by creating a Pulspeed API token and adding it to their GitHub repository secrets.

## What's Changed

The action repeats a request for up to a minute while Pulspeed is briefly unavailable, instead of failing the build at once. The README notes that the first run adds a daily scan.
