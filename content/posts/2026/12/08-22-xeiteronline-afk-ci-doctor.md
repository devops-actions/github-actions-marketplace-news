---
title: CI Doctor by xeiteronline-afk
date: 2026-12-08 22:41:06 +00:00
tags:
  - xeiteronline-afk
  - GitHub Actions
draft: false
repo: https://github.com/xeiteronline-afk/ci-doctor
marketplace: https://github.com/marketplace/actions/ci-doctor-by-xeiteronline-afk
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The CI Doctor GitHub Action analyzes the log of a failed CI build and automatically explains in a pull request comment what broke, why, and how to fix it using Claude. It solves the problem of identifying and explaining issues in CI builds without requiring manual intervention, automating tasks like updating PR comments on repeated failures.
---


Version updated for **https://github.com/xeiteronline-afk/ci-doctor** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ci-doctor-by-xeiteronline-afk) to find the latest changes.

## Action Summary

The CI Doctor GitHub Action analyzes the log of a failed CI build and automatically explains in a pull request comment what broke, why, and how to fix it using Claude. It solves the problem of identifying and explaining issues in CI builds without requiring manual intervention, automating tasks like updating PR comments on repeated failures.

## What's Changed

- Rename action for Marketplace: CI Doctor by xeiteronline-afk (cb12820)
- Release 1.0.0: add MIT license and Marketplace branding (54e44b8)
- Write README: usage, example, how it works, security, limitations (43ba761)
- Remove hello placeholder and keep the version in one place (4f91ddd)
- Add GitHub Action and run it on failed pull requests (b63181b)
- Add entry point that ties all steps together (a01ad0a)
- Add Claude explanation and GitHub client (7fbb6dc)
- Add extraction of relevant lines from CI logs (66988f4)
- Add secret masking for CI logs (6c86696)
- Add project skeleton with ruff, pytest and CI (e0e4864)
