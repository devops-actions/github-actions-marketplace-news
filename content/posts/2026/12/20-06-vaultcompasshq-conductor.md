---
title: Conductor Guardrail Gates
date: 2026-12-20 06:46:44 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.3.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The conductor GitHub Action is designed to ensure that a repository adheres to best practices by running comprehensive checks against secrets, vulnerabilities, package names, and intent contract violations. It automates the process of verifying these aspects before code is merged into the main branch, thereby enhancing security and reliability in development workflows. The action uses tools like gitleaks for secret detection and osv-scanner for vulnerability scanning, ensuring that potential issues are caught early in the development lifecycle.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.3.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

The conductor GitHub Action is designed to ensure that a repository adheres to best practices by running comprehensive checks against secrets, vulnerabilities, package names, and intent contract violations. It automates the process of verifying these aspects before code is merged into the main branch, thereby enhancing security and reliability in development workflows. The action uses tools like gitleaks for secret detection and osv-scanner for vulnerability scanning, ensuring that potential issues are caught early in the development lifecycle.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Pin the Action at v1.2.3 in the README and runbook by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/276
* Vulnerabilities gate: say partial coverage on the gate's own line by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/277
* Docs: require gates only after advisory is off; a skipped job passes a required check by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/278
* Say when a family gate ran from PATH; upgrading docs for 0.x to 1.x, hooks, required checks, timeouts by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/279
* Prepare the 1.3.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/280


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v1.2.3...v1.3.0
