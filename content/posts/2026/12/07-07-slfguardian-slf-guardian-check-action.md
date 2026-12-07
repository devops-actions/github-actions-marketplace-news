---
title: SLF Guardian check
date: 2026-12-07 07:03:54 +00:00
tags:
  - slfguardian
  - GitHub Actions
draft: false
repo: https://github.com/slfguardian/slf-guardian-check-action
marketplace: https://github.com/marketplace/actions/slf-guardian-check
version: v1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, SLF Guardian check, performs pre-action security checks on a pull request by vetting the npm/PyPI packages added or changed by the PR and statically auditing the source files it changes. The action checks for package existence, typosquatting, age, download count, install scripts, OSV advisories, and code audit issues such as exfiltration of environment variables, hard-coded secrets, and unsafe shell execution. It provides a summary with verdicts and findings for later steps to address potential security risks before the PR merges.
---


Version updated for **https://github.com/slfguardian/slf-guardian-check-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slf-guardian-check) to find the latest changes.

## Action Summary

This GitHub Action, SLF Guardian check, performs pre-action security checks on a pull request by vetting the npm/PyPI packages added or changed by the PR and statically auditing the source files it changes. The action checks for package existence, typosquatting, age, download count, install scripts, OSV advisories, and code audit issues such as exfiltration of environment variables, hard-coded secrets, and unsafe shell execution. It provides a summary with verdicts and findings for later steps to address potential security risks before the PR merges.

## What's Changed

Pre-merge checks for pull requests: vets the npm/PyPI packages a PR adds and statically audits the source files it changes, then fails the job on a block verdict.

- `uses: slfguardian/slf-guardian-check-action@v1`
- Free key with 50 calls: `POST https://slfguardian.com/v1/keys`
- No dependencies, Node 24 runner, findings in the job summary
