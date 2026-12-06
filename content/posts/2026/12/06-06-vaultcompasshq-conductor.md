---
title: Conductor Guardrail Gates
date: 2026-12-06 06:27:55 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v0.19.2
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The conductor GitHub Action automates security checks by running five gates over a policy file, init, hook, and report. It focuses on detecting hallucinated package names, credential catches before edits land, pull requests editing their own gate, changes reaching outside approved paths, secrets in git history, and known vulnerabilities. The action is designed to complement existing scanner tools, providing comprehensive security checks without modifying the codebase itself.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v0.19.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

The conductor GitHub Action automates security checks by running five gates over a policy file, init, hook, and report. It focuses on detecting hallucinated package names, credential catches before edits land, pull requests editing their own gate, changes reaching outside approved paths, secrets in git history, and known vulnerabilities. The action is designed to complement existing scanner tools, providing comprehensive security checks without modifying the codebase itself.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Move the README pins and sample reports to conductor 0.19.1 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/192
* Override cross-spawn to 7.1.2 (critical, development-only) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/195
* Release conductor v0.19.2: dep-guard 0.21.0 and vault-guard 1.13.6 by default by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/199


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v0.19.1...v0.19.2
