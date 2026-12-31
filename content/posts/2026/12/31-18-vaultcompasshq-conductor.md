---
title: Conductor Guardrail Gates
date: 2026-12-31 18:10:39 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.6.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  **Summary:** The `conductor` GitHub Action automates security checks to ensure that edited repositories adhere to established guidelines. It combines several existing tools (gitleaks, osv-scanner) and additional gates to detect hallucinated package names, credential exposure in git history, self-modifying pull requests, unauthorized path changes, and dependencies with known vulnerabilities. The action is designed for developers and CI systems, providing a comprehensive security posture for repository management.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.6.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

**Summary:** The `conductor` GitHub Action automates security checks to ensure that edited repositories adhere to established guidelines. It combines several existing tools (gitleaks, osv-scanner) and additional gates to detect hallucinated package names, credential exposure in git history, self-modifying pull requests, unauthorized path changes, and dependencies with known vulnerabilities. The action is designed for developers and CI systems, providing a comprehensive security posture for repository management.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Action: could-not-run on every stop before the gates, and repeated notes folded (held for 1.6.0) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/318
* Reports: what a could-not-run commit means, what to do next, and first-K counts that add up (held for 1.6.0) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/320
* First ten minutes: Quick start that runs the gates, safe hook advice, full commit ids for history findings by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/324
* conductor doctor: which versions run here, and are they behind by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/322
* A reusable workflow for the gates job by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/321
* Release 1.6.0 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/326


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v1.5.0...v1.6.0
