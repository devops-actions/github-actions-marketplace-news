---
title: HOL Blood Scanner
date: 2026-12-30 17:35:45 +00:00
tags:
  - hashgraph-online
  - GitHub Actions
draft: false
repo: https://github.com/hashgraph-online/blood-scanner
marketplace: https://github.com/marketplace/actions/hol-blood-scanner
version: action-v0.17.0
dependentsNumber: "8"
actionType: Composite
actionSummary: |
  The GitHub Action "HOL Blood Scanner" automates static security scanning of projects written in the Blood programming language to identify potential vulnerabilities such as committed secrets, dependencies that can change, native code, risky workflows, and missing tests. The scanner evaluates a project based on predefined rules and provides a score out of 100, indicating its overall quality and potential risks. It helps reviewers assess the security posture of their projects before using them. The Action is available on GitHub Marketplace and can be easily integrated into a project's workflow to ensure compliance with security standards.
---


Version updated for **https://github.com/hashgraph-online/blood-scanner** to version **action-v0.17.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hol-blood-scanner) to find the latest changes.

## Action Summary

The GitHub Action "HOL Blood Scanner" automates static security scanning of projects written in the Blood programming language to identify potential vulnerabilities such as committed secrets, dependencies that can change, native code, risky workflows, and missing tests. The scanner evaluates a project based on predefined rules and provides a score out of 100, indicating its overall quality and potential risks. It helps reviewers assess the security posture of their projects before using them. The Action is available on GitHub Marketplace and can be easily integrated into a project's workflow to ensure compliance with security standards.

## What's Changed

Scan a Blood project in a GitHub workflow. The Action downloads blood-scanner 0.17.0, checks its digest, reads the source and reports what it found. It never builds or runs the code it scans.

```yaml
- uses: hashgraph-online/blood-scanner@adc567eae3de3145fafab1993d873a3d47d89c32 # action-v0.17.0
```

[What changed in blood-scanner 0.17.0](https://github.com/hashgraph-online/blood-scanner/releases/tag/v0.17.0). The [README](https://github.com/hashgraph-online/blood-scanner#readme) covers inputs, outputs and the full workflow.

