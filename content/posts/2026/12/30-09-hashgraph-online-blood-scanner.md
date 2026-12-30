---
title: HOL Blood Scanner
date: 2026-12-30 09:42:47 +00:00
tags:
  - hashgraph-online
  - GitHub Actions
draft: false
repo: https://github.com/hashgraph-online/blood-scanner
marketplace: https://github.com/marketplace/actions/hol-blood-scanner
version: action-v0.16.1
dependentsNumber: "8"
actionType: Composite
actionSummary: |
  This GitHub Action checks a Blood project for various security and quality issues, such as committed secrets, dependencies that can change, native code, risky workflows, missing tests, and more. It uses a JSON manifest to ensure consistent scanning results across different versions of the scanner file. The action runs on push events to branches or pull requests and is configurable with options like `min_score` and `fail_on_severity`.
---


Version updated for **https://github.com/hashgraph-online/blood-scanner** to version **action-v0.16.1**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hol-blood-scanner) to find the latest changes.

## Action Summary

This GitHub Action checks a Blood project for various security and quality issues, such as committed secrets, dependencies that can change, native code, risky workflows, missing tests, and more. It uses a JSON manifest to ensure consistent scanning results across different versions of the scanner file. The action runs on push events to branches or pull requests and is configurable with options like `min_score` and `fail_on_severity`.

## What's Changed

Scan a Blood project in a GitHub workflow. The Action downloads blood-scanner 0.16.1, checks its digest, reads the source and reports what it found. It never builds or runs the code it scans.

```yaml
- uses: hashgraph-online/blood-scanner@68ef3256685bdd69a967fc1e27b074032d076ed8 # action-v0.16.1
```

[What changed in blood-scanner 0.16.1](https://github.com/hashgraph-online/blood-scanner/releases/tag/v0.16.1). The [README](https://github.com/hashgraph-online/blood-scanner#readme) covers inputs, outputs and the full workflow.

