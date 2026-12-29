---
title: scan-sign
date: 2026-12-29 11:10:12 +00:00
tags:
  - abook-presidio
  - GitHub Actions
draft: false
repo: https://github.com/abook-presidio/scan-sign
marketplace: https://github.com/marketplace/actions/scan-sign
version: alpha16
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This action automates the scanning and signing of containers to identify vulnerabilities, secrets, malware, and sensitive data. It uses a WiZ service account for authentication and requires specific secrets in your GitHub pipeline for cloud provider credentials and client IDs/keys. The action provides a simple way to integrate security checks into CI/CD pipelines for containerized applications.
---


Version updated for **https://github.com/abook-presidio/scan-sign** to version **alpha16**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scan-sign) to find the latest changes.

## Action Summary

This action automates the scanning and signing of containers to identify vulnerabilities, secrets, malware, and sensitive data. It uses a WiZ service account for authentication and requires specific secrets in your GitHub pipeline for cloud provider credentials and client IDs/keys. The action provides a simple way to integrate security checks into CI/CD pipelines for containerized applications.

## What's Changed

- moved around noation files (732f9a1)
- looking for notation path (74e1762)
- changing notation CLI (1f84f05)
- adding notation cli files (959e629)
- changing tag to lower case (ec00d31)
- updating action and adding README (39ff501)
- changing path for cli (e5dcf3b)
- adding addititional scans and ECR credential helper (f17bb4a)
- back to string comparison (9e435fd)
- adding missing shell (ecd62a2)
