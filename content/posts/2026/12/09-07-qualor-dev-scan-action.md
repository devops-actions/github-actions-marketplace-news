---
title: Qualor scan
date: 2026-12-09 07:07:54 +00:00
tags:
  - qualor-dev
  - GitHub Actions
draft: false
repo: https://github.com/qualor-dev/scan-action
marketplace: https://github.com/marketplace/actions/qualor-scan
version: v0.19.0
dependentsNumber: "3"
actionType: Docker
actionSummary: |
  This GitHub Action automates the Qualor code quality and security scanning process in GitHub Actions. It scans your repository with the `qualor/scanner` image, uploads results to your own Qualor server, and fails the step if the quality gate fails. On pull requests, it posts check runs, review comments on changed lines, and a summary comment. With AI review enabled, it also creates threads for AI reviewers. The action uses environment variables or secrets for connecting to the Qualor server and project token.
---


Version updated for **https://github.com/qualor-dev/scan-action** to version **v0.19.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qualor-scan) to find the latest changes.

## Action Summary

This GitHub Action automates the Qualor code quality and security scanning process in GitHub Actions. It scans your repository with the `qualor/scanner` image, uploads results to your own Qualor server, and fails the step if the quality gate fails. On pull requests, it posts check runs, review comments on changed lines, and a summary comment. With AI review enabled, it also creates threads for AI reviewers. The action uses environment variables or secrets for connecting to the Qualor server and project token.

## What's Changed

For Qualor 0.19.0.

- `qualor-dev/scan-action@v0.19.0` runs `qualor/scanner:0.19.0`, which adds test protection on pull request scans and 59 new security rules.
- `qualor-dev/scan-action/dotnet@v0.19.0` runs `qualor/scanner-dotnet:0.19.0` around your own build.
- `qualor-dev/scan-action/fix@v0.19.0` copies `qualor` out of `qualor/scanner:0.19.0`.

See the README for the workflow and the inputs. Documentation: https://qualor.dev/docs/github

