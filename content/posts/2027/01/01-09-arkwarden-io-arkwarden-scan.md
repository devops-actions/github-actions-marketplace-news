---
title: ArkWarden Scan
date: 2027-01-01 09:25:21 +00:00
tags:
  - arkwarden-io
  - GitHub Actions
draft: false
repo: https://github.com/arkwarden-io/arkwarden-scan
marketplace: https://github.com/marketplace/actions/arkwarden-scan
version: v0.1.15
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  **ArkWarden Scan is an open-source infrastructure as code scanner that automates the execution of static analysis tools, such as Terraform fmt, TFLint, Trivy, Checkov, and ArkWarden's native rules. It ensures determinism by using pinned versions of these tools and providers, preventing changes to tooling from affecting scan results. The action outputs findings in a SARIF format and provides features like comparing branch changes, writing baselines, and outputting verdicts. This helps teams maintain consistent security standards across their infrastructure codebase.**
---


Version updated for **https://github.com/arkwarden-io/arkwarden-scan** to version **v0.1.15**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/arkwarden-scan) to find the latest changes.

## Action Summary

**ArkWarden Scan is an open-source infrastructure as code scanner that automates the execution of static analysis tools, such as Terraform fmt, TFLint, Trivy, Checkov, and ArkWarden's native rules. It ensures determinism by using pinned versions of these tools and providers, preventing changes to tooling from affecting scan results. The action outputs findings in a SARIF format and provides features like comparing branch changes, writing baselines, and outputting verdicts. This helps teams maintain consistent security standards across their infrastructure codebase.**

## What's Changed

## [0.1.15](https://github.com/arkwarden-io/arkwarden-scan/compare/v0.1.14...v0.1.15) (2026-12-31)


### Bug Fixes

* **hcl:** read the first block of a file that starts with a byte order mark ([#82](https://github.com/arkwarden-io/arkwarden-scan/issues/82)) ([b7807b1](https://github.com/arkwarden-io/arkwarden-scan/commit/b7807b1e2ba7d57b6bc1b57f7d638e61ff3a1c60577e2b4eac1ea9119ccda0e0))
* **rules:** report that a write-only argument can replace the resource ([#81](https://github.com/arkwarden-io/arkwarden-scan/issues/81)) ([2908f39](https://github.com/arkwarden-io/arkwarden-scan/commit/2908f3968e456ddab0f3892805343fab82713851cfeaf1c512050e8bb2f647c3))
