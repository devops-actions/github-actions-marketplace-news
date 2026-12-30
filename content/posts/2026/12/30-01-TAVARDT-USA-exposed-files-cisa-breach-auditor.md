---
title: TAVARDT US Exposed Files & Credential Leak Auditor (CISA)
date: 2026-12-30 01:11:39 +00:00
tags:
  - TAVARDT-USA
  - GitHub Actions
draft: false
repo: https://github.com/TAVARDT-USA/exposed-files-cisa-breach-auditor
marketplace: https://github.com/marketplace/actions/tavardt-us-exposed-files-credential-leak-auditor-cisa
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `exposed-files-cisa-breach-auditor`, automates the detection and prevention of security vulnerabilities by validating content signatures on web targets. It focuses on identifying sensitive files such as `.env`, `.git/HEAD`, `.sql`, and `.json` to prevent potential data breaches under US state and federal breach laws, including CCPA/CPRA, SEC cyber disclosure, and state AG breach statutes. The action supports zero-dependency CLI usage and GitHub Actions for CI/CD integration, with features to detect HTTP 200 responses as false positives and provide clear reports on the status of exposed files.
---


Version updated for **https://github.com/TAVARDT-USA/exposed-files-cisa-breach-auditor** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tavardt-us-exposed-files-credential-leak-auditor-cisa) to find the latest changes.

## Action Summary

This GitHub Action, `exposed-files-cisa-breach-auditor`, automates the detection and prevention of security vulnerabilities by validating content signatures on web targets. It focuses on identifying sensitive files such as `.env`, `.git/HEAD`, `.sql`, and `.json` to prevent potential data breaches under US state and federal breach laws, including CCPA/CPRA, SEC cyber disclosure, and state AG breach statutes. The action supports zero-dependency CLI usage and GitHub Actions for CI/CD integration, with features to detect HTTP 200 responses as false positives and provide clear reports on the status of exposed files.

## What's Changed

Zero-dependency auditor detecting exposed .env, .git, SQL dumps, and cloud credentials with soft-404 signature filtering for CISA hygiene and US breach prevention.
