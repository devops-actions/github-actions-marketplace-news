---
title: depguard npm malware and install safety
date: 2026-12-31 09:10:04 +00:00
tags:
  - mopanc
  - GitHub Actions
draft: false
repo: https://github.com/mopanc/depguard-action
marketplace: https://github.com/marketplace/actions/depguard-npm-malware-and-install-safety
version: v1.1.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The depguard GitHub Action checks for known-malicious npm versions, ensures robust install settings, and audits dependencies to protect against supply-chain attacks. It fails the build if a known-malicious version is found or when install scripts are missing, providing actionable feedback in the job summary. Additionally, it can upload SARIF reports for dependencies to GitHub Code Scanning for early detection of vulnerabilities.
---


Version updated for **https://github.com/mopanc/depguard-action** to version **v1.1.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/depguard-npm-malware-and-install-safety) to find the latest changes.

## Action Summary

The depguard GitHub Action checks for known-malicious npm versions, ensures robust install settings, and audits dependencies to protect against supply-chain attacks. It fails the build if a known-malicious version is found or when install scripts are missing, providing actionable feedback in the job summary. Additionally, it can upload SARIF reports for dependencies to GitHub Code Scanning for early detection of vulnerabilities.

## What's Changed

**Your build may turn red after this update.** When a lock file cannot be read, or npm does not answer, the Action now fails and says INCOMPLETE. Before, it could pass without having checked everything.

- Runs depguard 1.27.0 by default.
- Incomplete results are never shown as clean. An incomplete SARIF report is not uploaded, so it does not close open alerts.
- The Action is now tested on GitHub with a clean project, an exposed one and one with a damaged lock file.

`@v1` points to this version.

