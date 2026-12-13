---
title: Conductor Guardrail Gates
date: 2026-12-13 14:45:44 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.1.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  conductor is a GitHub Action designed to automate security checks on repository edits. It integrates multiple security tools including gitleaks and osv-scanner to detect potential issues such as hallucinated package names, credentials, pull request editing their own gate, changes that reach outside approved paths, and known vulnerabilities. The action runs these checks over various stages of the commit process and provides a summary of findings on both pull requests and repository pushes.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.1.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

conductor is a GitHub Action designed to automate security checks on repository edits. It integrates multiple security tools including gitleaks and osv-scanner to detect potential issues such as hallucinated package names, credentials, pull request editing their own gate, changes that reach outside approved paths, and known vulnerabilities. The action runs these checks over various stages of the commit process and provides a summary of findings on both pull requests and repository pushes.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Pin the Action at v1.0.0 in the README recipes and the adopter runbook by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/223
* Docs: rollback, advisory red results, fixture shapes, release-age gates by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/224
* LICENSE: name the holder as Vault & Compass LLC by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/225
* Docs: stability policy, undocumented inputs and rule ids, registry-signature advice by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/226
* Hook: run the node and conductor that init recorded (issue 215) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/227
* Prepare the 1.1.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/228


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v1.0.0...v1.1.0
