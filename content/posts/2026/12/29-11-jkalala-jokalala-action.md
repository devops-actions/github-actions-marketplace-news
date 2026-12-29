---
title: Jokalala CLI Scan
date: 2026-12-29 11:48:45 +00:00
tags:
  - jkalala
  - GitHub Actions
draft: false
repo: https://github.com/jkalala/jokalala-action
marketplace: https://github.com/marketplace/actions/jokalala-cli-scan
version: v1.0.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Jokalala CLI Scan action automates security vulnerability scanning using the jokalala-cli tool. It supports multiple programming languages, scans source code locally or on a cloud backend, and can fail the workflow based on severity thresholds. The action generates SARIF reports which are uploaded to GitHub Code Scanning for visibility and analysis, even when findings exceed predefined severity levels.
---


Version updated for **https://github.com/jkalala/jokalala-action** to version **v1.0.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/jokalala-cli-scan) to find the latest changes.

## Action Summary

The Jokalala CLI Scan action automates security vulnerability scanning using the jokalala-cli tool. It supports multiple programming languages, scans source code locally or on a cloud backend, and can fail the workflow based on severity thresholds. The action generates SARIF reports which are uploaded to GitHub Code Scanning for visibility and analysis, even when findings exceed predefined severity levels.

## What's Changed

﻿Install jokalala-cli 0.4.4 by default and pass --fail-on-parse on every scan.

