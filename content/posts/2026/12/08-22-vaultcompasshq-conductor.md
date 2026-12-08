---
title: Conductor Guardrail Gates
date: 2026-12-08 22:49:46 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.0.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  **Summary**: The conductor action is a tool that automates security checks by running five gates over a policy file, an init script, a hook, and a report. It integrates with popular tools like Gitleaks and OSV-Scanner to detect hallucinated package names, credentials, pull requests that edit their own gate, changes outside approved paths, and dependencies with known advisories. The action is designed to prevent security vulnerabilities and ensure adherence to defined intent contracts in repositories.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.0.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

**Summary**: The conductor action is a tool that automates security checks by running five gates over a policy file, an init script, a hook, and a report. It integrates with popular tools like Gitleaks and OSV-Scanner to detect hallucinated package names, credentials, pull requests that edit their own gate, changes outside approved paths, and dependencies with known advisories. The action is designed to prevent security vulnerabilities and ensure adherence to defined intent contracts in repositories.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Move the README pins and sample reports to conductor 0.19.2 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/201
* Override glob to 14.0.6 (development-only) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/202
* docs: what each gate does not catch, and what failing closed costs by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/204
* Give a gate that ran and failed its own SARIF run, and say SARIF was not uploaded by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/207
* Run the wall-clock test suites serially after the rest (issue 137) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/209
* Hand an unfrozen intent draft to the gate under require-frozen false (issue 174) by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/208
* Say how to clear a blocking advisory, and write the policy when init refuses the hook by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/211
* Say on the clean summary line when the secrets gate skipped placeholders by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/212
* Add the adopter runbook: from advisory to required on one page by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/213
* Adopter runbook: already running the gates, what a run costs, and clearing an outage by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/218
* Step summary: read control changes by position, and keep every report line one line by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/220
* Add issue templates by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/221
* Prepare the 1.0.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/222


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v0.19.2...v1.0.0
