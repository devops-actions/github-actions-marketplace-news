---
title: Hilvanor AI PR Check (QA & Security + SARIF)
date: 2026-12-30 00:14:46 +00:00
tags:
  - quality-vanguard-uy
  - GitHub Actions
draft: false
repo: https://github.com/quality-vanguard-uy/hilvanor-pr-check
marketplace: https://github.com/marketplace/actions/hilvanor-ai-pr-check-qa-security-sarif
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates AI-driven security and quality checks for Pull Requests. It identifies issues such as fake mock tests, broken API/JSON contracts, hallucinated symbols, and leaked secrets before merging the code. The action uses a deterministic secret guard to ensure non-overridable hardcoded credentials are blocked. It also includes test auditors, checkpoint/reviewers, and security reviewers for comprehensive checks on PRs. The results are posted as a clean Markdown verdict table on the PR and uploaded as SARIF 2.1.0 to GitHub Code Scanning for easy integration with other tools.
---


Version updated for **https://github.com/quality-vanguard-uy/hilvanor-pr-check** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hilvanor-ai-pr-check-qa-security-sarif) to find the latest changes.

## Action Summary

This GitHub Action automates AI-driven security and quality checks for Pull Requests. It identifies issues such as fake mock tests, broken API/JSON contracts, hallucinated symbols, and leaked secrets before merging the code. The action uses a deterministic secret guard to ensure non-overridable hardcoded credentials are blocked. It also includes test auditors, checkpoint/reviewers, and security reviewers for comprehensive checks on PRs. The results are posted as a clean Markdown verdict table on the PR and uploaded as SARIF 2.1.0 to GitHub Code Scanning for easy integration with other tools.

## What's Changed

- feat: initial Hilvanor AI PR Check GitHub Action (v1.0.0) (4f5d5ca)
