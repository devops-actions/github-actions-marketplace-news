---
title: kagami integration with GitHub Actions
date: 2026-12-07 14:14:23 +00:00
tags:
  - zunda-inc
  - GitHub Actions
draft: false
repo: https://github.com/zunda-inc/kagami-actions
marketplace: https://github.com/marketplace/actions/kagami-integration-with-github-actions
version: v1.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of checking for publicly disclosed vulnerabilities in software packages using the `kagami` tool. It supports various ecosystems and advisory types, including those that are not directly audited by tools like package managers like `go get`. The action allows users to define which software they want to check in a `kagami.yaml` file and run it on a schedule or manually. If vulnerabilities are found, the action can fail the job based on the specified severity level, making it easier for developers to stay informed about potential security issues.
---


Version updated for **https://github.com/zunda-inc/kagami-actions** to version **v1.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kagami-integration-with-github-actions) to find the latest changes.

## Action Summary

This GitHub Action automates the process of checking for publicly disclosed vulnerabilities in software packages using the `kagami` tool. It supports various ecosystems and advisory types, including those that are not directly audited by tools like package managers like `go get`. The action allows users to define which software they want to check in a `kagami.yaml` file and run it on a schedule or manually. If vulnerabilities are found, the action can fail the job based on the specified severity level, making it easier for developers to stay informed about potential security issues.

## What's Changed

- Updated kagami to `0.4.2`.
