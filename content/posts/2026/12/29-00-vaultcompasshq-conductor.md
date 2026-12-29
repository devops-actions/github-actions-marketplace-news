---
title: Conductor Guardrail Gates
date: 2026-12-29 00:42:43 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/conductor
marketplace: https://github.com/marketplace/actions/conductor-guardrail-gates
version: v1.4.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action, conductor, is designed to automate security checks on repository edits by running five predefined gates: gitleaks (for detecting secrets) and osv-scanner (for identifying known vulnerabilities). It helps maintainers ensure that their code does not introduce unauthorized dependencies, secret information, or changes outside approved paths. The action can be run on developer machines or GitHub Actions, but it is primarily tested for use with Node.js projects.
---


Version updated for **https://github.com/vaultcompasshq/conductor** to version **v1.4.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/conductor-guardrail-gates) to find the latest changes.

## Action Summary

This GitHub Action, conductor, is designed to automate security checks on repository edits by running five predefined gates: gitleaks (for detecting secrets) and osv-scanner (for identifying known vulnerabilities). It helps maintainers ensure that their code does not introduce unauthorized dependencies, secret information, or changes outside approved paths. The action can be run on developer machines or GitHub Actions, but it is primarily tested for use with Node.js projects.

## What's Changed

Published @vaultcompass/conductor to npm.


## What's Changed
* Pin the Action at v1.3.1 in the README and runbook by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/287
* Build(deps): bump the codeql group across 1 directory with 2 updates by @dependabot[bot] in https://github.com/vaultcompasshq/conductor/pull/282
* Build(deps): bump softprops/action-gh-release from 3.0.5 to 3.0.6 in the actions group across 1 directory by @dependabot[bot] in https://github.com/vaultcompasshq/conductor/pull/283
* Build(deps-dev): bump @types/node from 22.20.1 to 22.20.8 in the dev-dependencies group across 1 directory by @dependabot[bot] in https://github.com/vaultcompasshq/conductor/pull/285
* Turn setup-node's automatic cache off in the gates-job recipes by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/288
* Retry the gitleaks and osv-scanner downloads in the install step by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/289
* Runbook: start at the steps, and say what a first run meets by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/291
* Runbook: a first run shows the backlog by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/293
* Pull request comment and step summary: a summary table above the report by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/292
* Release 1.4.0 by @MelroySaldanha in https://github.com/vaultcompasshq/conductor/pull/294


**Full Changelog**: https://github.com/vaultcompasshq/conductor/compare/v1.3.1...v1.4.0
