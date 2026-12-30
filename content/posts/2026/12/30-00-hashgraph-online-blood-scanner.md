---
title: HOL Blood Scanner
date: 2026-12-30 00:04:23 +00:00
tags:
  - hashgraph-online
  - GitHub Actions
draft: false
repo: https://github.com/hashgraph-online/blood-scanner
marketplace: https://github.com/marketplace/actions/hol-blood-scanner
version: action-v0.16.0
dependentsNumber: "6"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of scanning Blood projects for various security, quality, and compliance issues. It checks for committed secrets, outdated dependencies, native code, risky workflows, and missing tests. The scanner provides a gate by scoring each project out of 100 and reports findings at a specified severity level.
---


Version updated for **https://github.com/hashgraph-online/blood-scanner** to version **action-v0.16.0**.

- This action is used across all versions by **6** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hol-blood-scanner) to find the latest changes.

## Action Summary

This GitHub Action automates the process of scanning Blood projects for various security, quality, and compliance issues. It checks for committed secrets, outdated dependencies, native code, risky workflows, and missing tests. The scanner provides a gate by scoring each project out of 100 and reports findings at a specified severity level.

## What's Changed

Scan a Blood project in a GitHub workflow. The Action downloads blood-scanner 0.16.0, checks its digest, reads the source and reports what it found. It never builds or runs the code it scans.

```yaml
- uses: hashgraph-online/blood-scanner@33e018ea644b1697ad1a28cfb1020764f9c7f8fb # action-v0.16.0
```

[What changed in blood-scanner 0.16.0](https://github.com/hashgraph-online/blood-scanner/releases/tag/v0.16.0). The [README](https://github.com/hashgraph-online/blood-scanner#readme) covers inputs, outputs and the full workflow.

