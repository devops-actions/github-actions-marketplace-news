---
title: FetchSandbox Release Gate
date: 2027-01-01 09:11:45 +00:00
tags:
  - fetchsandbox
  - GitHub Actions
draft: false
repo: https://github.com/fetchsandbox/verify-action
marketplace: https://github.com/marketplace/actions/fetchsandbox-release-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The FetchSandbox Release Gate GitHub Action automates application tests or fs-grade checks, attaches resulting proof receipts to pull requests, and helps detect regressions using the Phase 1 backend. It supports automated testing on various events such as `pull_request`, `push`, `workflow_dispatch`, or `schedule`. The action allows for fine-grained control over error handling and provides options to save hosted receipts and enable sticky PR comments.
---


Version updated for **https://github.com/fetchsandbox/verify-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fetchsandbox-release-gate) to find the latest changes.

## Action Summary

The FetchSandbox Release Gate GitHub Action automates application tests or fs-grade checks, attaches resulting proof receipts to pull requests, and helps detect regressions using the Phase 1 backend. It supports automated testing on various events such as `pull_request`, `push`, `workflow_dispatch`, or `schedule`. The action allows for fine-grained control over error handling and provides options to save hosted receipts and enable sticky PR comments.

## What's Changed

FetchSandbox Release Gate runs application and agent checks inside the PR runner, saves durable state receipts, and updates one comment per pull request. It supports advisory and strict modes for trusted same-repository pull requests.

Requires FetchSandbox CLI 0.5.0 and a FetchSandbox account API key. Use synthetic data in shareable receipts.

