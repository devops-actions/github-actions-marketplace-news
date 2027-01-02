---
title: "HOL Blood Scanner"
date: 2027-01-02 09:10:39 +00:00
tags:
  - "hashgraph-online"
  - GitHub Actions
draft: false
repo: "https://github.com/hashgraph-online/blood-scanner"
marketplace: "https://github.com/marketplace/actions/hol-blood-scanner"
version: "action-v0.21.0"
dependentsNumber: "26"
actionType: "Composite"
actionSummary: "This GitHub Action, \"HOL Blood Scanner,\" automates security checks on projects written in the [Blood](https://github.com/anomalyco/blood) programming language. It identifies and flags potential issues such as committed secrets, outdated dependencies, native code usage, risky workflows, and missing tests, providing a comprehensive score out of 100. The scanner is used to ensure project trustworthiness before use, leveraging the HOL Blood registry and Awesome Blood for monitoring results."
---


Version updated for **https://github.com/hashgraph-online/blood-scanner** to version **action-v0.21.0**.

- This action is used across all versions by **26** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hol-blood-scanner) to find the latest changes.

## Action Summary

This GitHub Action, "HOL Blood Scanner," automates security checks on projects written in the [Blood](https://github.com/anomalyco/blood) programming language. It identifies and flags potential issues such as committed secrets, outdated dependencies, native code usage, risky workflows, and missing tests, providing a comprehensive score out of 100. The scanner is used to ensure project trustworthiness before use, leveraging the HOL Blood registry and Awesome Blood for monitoring results.

## What's Changed

Scan a Blood project in a GitHub workflow. The Action downloads blood-scanner 0.21.0, checks its digest, reads the source and reports what it found. It never builds or runs the code it scans.

```yaml
- uses: hashgraph-online/blood-scanner@157bd46e01f85fc4b200f6770858afaaf4d26784 # action-v0.21.0
```

[What changed in blood-scanner 0.21.0](https://github.com/hashgraph-online/blood-scanner/releases/tag/v0.21.0). The [README](https://github.com/hashgraph-online/blood-scanner#readme) covers inputs, outputs and the full workflow.

