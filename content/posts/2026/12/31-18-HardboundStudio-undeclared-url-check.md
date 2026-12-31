---
title: Undeclared URL check
date: 2026-12-31 18:39:17 +00:00
tags:
  - HardboundStudio
  - GitHub Actions
draft: false
repo: https://github.com/HardboundStudio/undeclared-url-check
marketplace: https://github.com/marketplace/actions/undeclared-url-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Undeclared URL check action is a small Python script that verifies if your app uses any undeclared web addresses in its codebase. It checks all URLs specified in the `.network-allow` file against those used in the project's source and configuration files. If it finds any unknown URLs, the build fails, indicating which line of code references them. The action is designed to ensure that your app only accesses declared hosts and helps maintain privacy or offline functionality.
---


Version updated for **https://github.com/HardboundStudio/undeclared-url-check** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/undeclared-url-check) to find the latest changes.

## Action Summary

The Undeclared URL check action is a small Python script that verifies if your app uses any undeclared web addresses in its codebase. It checks all URLs specified in the `.network-allow` file against those used in the project's source and configuration files. If it finds any unknown URLs, the build fails, indicating which line of code references them. The action is designed to ensure that your app only accesses declared hosts and helps maintain privacy or offline functionality.

## What's Changed

Use the check as a GitHub Action:

    - uses: HardboundStudio/undeclared-url-check@v1

It fails the build when your code holds a web address that is not in `.network-allow`. The README shows the whole workflow file.
