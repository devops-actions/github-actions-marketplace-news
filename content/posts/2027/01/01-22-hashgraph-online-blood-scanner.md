---
title: "HOL Blood Scanner"
date: 2027-01-01 22:32:47 +00:00
tags:
  - "hashgraph-online"
  - GitHub Actions
draft: false
repo: "https://github.com/hashgraph-online/blood-scanner"
marketplace: "https://github.com/marketplace/actions/hol-blood-scanner"
version: "action-v0.20.2"
dependentsNumber: "14"
actionType: "Composite"
actionSummary: "The HOL Blood Scanner is a GitHub Action that performs static analysis on projects written in the Blood programming language to ensure they meet best practices and security standards before being used or merged into a codebase. It checks for committed secrets, outdated dependencies, native code, risky workflows, missing tests, and more, providing a gate with a score out of 100. The action is available on GitHub Marketplace and can be easily integrated into workflows to ensure project integrity during pull requests and pushes."
---


Version updated for **https://github.com/hashgraph-online/blood-scanner** to version **action-v0.20.2**.

- This action is used across all versions by **14** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hol-blood-scanner) to find the latest changes.

## Action Summary

The HOL Blood Scanner is a GitHub Action that performs static analysis on projects written in the Blood programming language to ensure they meet best practices and security standards before being used or merged into a codebase. It checks for committed secrets, outdated dependencies, native code, risky workflows, missing tests, and more, providing a gate with a score out of 100. The action is available on GitHub Marketplace and can be easily integrated into workflows to ensure project integrity during pull requests and pushes.

## What's Changed

Scan a Blood project in a GitHub workflow. The Action downloads blood-scanner 0.20.2, checks its digest, reads the source and reports what it found. It never builds or runs the code it scans.

```yaml
- uses: hashgraph-online/blood-scanner@a2c68f07bcdee331dccb0f0f775c4a44af667569 # action-v0.20.2
```

[What changed in blood-scanner 0.20.2](https://github.com/hashgraph-online/blood-scanner/releases/tag/v0.20.2). The [README](https://github.com/hashgraph-online/blood-scanner#readme) covers inputs, outputs and the full workflow.

