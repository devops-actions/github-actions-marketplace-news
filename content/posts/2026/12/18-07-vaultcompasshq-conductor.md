---
title: Conductor Guardrail Gates
date: 2026-12-18 07:00:54 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.2.2
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The conductor GitHub Action is a comprehensive security check that automates several critical tasks to ensure code integrity and maintain repository policies. It runs five gates: gitleaks (vulnerabilities) and osv-scanner (known vulnerabilities), dep-guard (dependency names), intent-checker, and history-scan. The action helps prevent common issues such as hallucinated package names, credentials, pull requests that edit their own gates, and changes that exceed approved boundaries. It is designed to work on both developer machines and GitHub Actions and requires Node 22 or later.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.2.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

The conductor GitHub Action is a comprehensive security check that automates several critical tasks to ensure code integrity and maintain repository policies. It runs five gates: gitleaks (vulnerabilities) and osv-scanner (known vulnerabilities), dep-guard (dependency names), intent-checker, and history-scan. The action helps prevent common issues such as hallucinated package names, credentials, pull requests that edit their own gates, and changes that exceed approved boundaries. It is designed to work on both developer machines and GitHub Actions and requires Node 22 or later.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Pin the Action at v1.2.1 in the README and runbook by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/261
* Move the vault-guard default to 1.15.2 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/265
* Build(deps): bump the codeql group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/vaultcompasshq/conductor/pull/252
* Move semver past GHSA-rfgr-cjwv-66j6 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/267
* Fix three demo output issues: backtick escape, manifests note wording, pointer in comment (262, 263, 264) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/268
* init: owner and mode rule for the recorded node, entry and install (issue 255) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/266
* Prepare the 1.2.2 release by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/270


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v1.2.1...v1.2.2
