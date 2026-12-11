---
title: SecureCI GHA
date: 2026-12-11 07:07:51 +00:00
tags:
  - secure-ci
  - GitHub Actions
draft: false
repo: https://github.com/secure-ci/cli
marketplace: https://github.com/marketplace/actions/secureci-gha
version: v1.7.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The GitHub Action `secureci` automates the testing and vetting of GitHub Actions before pushing them to a repository. It runs workflows locally, validates them against pipeline standards, checks for template injection, over-broad GITHUB_TOKEN permissions, untrusted code execution risks, governance policies, supply-chain drift detection, and provides library use capabilities for validating, inventorying, pinning, and updating workflow files. The action uses context-availability rules and rejects invalid `if:` conditions like the GitHub runner does, leading to fewer false positives. It can be installed via npm or as a standalone binary for various platforms without requiring Node.js.
---


Version updated for **https://github.com/secure-ci/cli** to version **v1.7.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/secureci-gha) to find the latest changes.

## Action Summary

The GitHub Action `secureci` automates the testing and vetting of GitHub Actions before pushing them to a repository. It runs workflows locally, validates them against pipeline standards, checks for template injection, over-broad GITHUB_TOKEN permissions, untrusted code execution risks, governance policies, supply-chain drift detection, and provides library use capabilities for validating, inventorying, pinning, and updating workflow files. The action uses context-availability rules and rejects invalid `if:` conditions like the GitHub runner does, leading to fewer false positives. It can be installed via npm or as a standalone binary for various platforms without requiring Node.js.

## What's Changed

## What's Changed
* feat: internal App support: runner upload, core exports, lenient transitive actions by @jabranr in https://github.com/secure-ci/cli/pull/104
* docs: call the --contract file a governance policy by @jabranr in https://github.com/secure-ci/cli/pull/105
* docs: team@ contact address and a shorter library use section by @jabranr in https://github.com/secure-ci/cli/pull/106
* feat: release 1.7.0 with runner upload, app-url and App core exports by @jabranr in https://github.com/secure-ci/cli/pull/107


**Full Changelog**: https://github.com/secure-ci/cli/compare/v1.6.1...v1.7.0
