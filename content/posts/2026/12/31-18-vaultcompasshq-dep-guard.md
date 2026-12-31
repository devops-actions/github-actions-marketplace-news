---
title: Dep Guard Dependency Gate
date: 2026-12-31 18:12:35 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/dep-guard
marketplace: https://github.com/marketplace/actions/dep-guard-dependency-gate
version: v0.24.0
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  The dep-guard GitHub Action scans package names before installation to block risky dependencies by detecting unknown packages and typosquatting. It helps prevent the installation of unverified or malicious packages, ensuring that only known and safe dependencies are used in projects. The action uses offline checks with a corpus of real npm and Python package names to verify new additions.
---


Version updated for **https://github.com/vaultcompasshq/dep-guard** to version **v0.24.0**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dep-guard-dependency-gate) to find the latest changes.

## Action Summary

The dep-guard GitHub Action scans package names before installation to block risky dependencies by detecting unknown packages and typosquatting. It helps prevent the installation of unverified or malicious packages, ensuring that only known and safe dependencies are used in projects. The action uses offline checks with a corpus of real npm and Python package names to verify new additions.

## What's Changed

Published `@vaultcompass/dep-guard` and `@vaultcompass/dep-guard-core` to npm.


## What's Changed
* Move the CI gate pin, the devDependency and the README Action pin to dep-guard 0.23.1 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/211
* Run the guardrails job on conductor v1.3.1 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/212
* Bump the codeql group with 3 updates by @dependabot[bot] in https://github.com/vaultcompasshq/dep-guard/pull/205
* Bump softprops/action-gh-release from 3.0.5 to 3.0.6 in the actions group across 1 directory by @dependabot[bot] in https://github.com/vaultcompasshq/dep-guard/pull/213
* Bump @types/node from 22.20.1 to 22.20.8 in the dev-dependencies group across 1 directory by @dependabot[bot] in https://github.com/vaultcompasshq/dep-guard/pull/214
* Run the guardrails job on conductor v1.4.0 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/218
* The manifest-parse refusal names the config file, shows the JSON to add, and counts what was not judged by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/219
* manifest-parse refusal: a path no exact ignorePaths entry can name is told only to fix the file (issue 215) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/220
* Stray manifests that do not parse: the rest is judged and the run is still exit 2 (issue 215) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/223
* Text report groups a resemblance repeated across manifests; a low resemblance says it is one (issue 217) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/222
* Text report counts blocking findings under test and fixture paths; JSON carries the two numbers (issue 216) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/221
* A git or url source a manifest declares is reported as non-registry-source (issue 216) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/225
* Popularity list: a nominated name must pass a download floor and an age check (issue 217, scripts only) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/224
* A trust-base run stops when a manifest is unreadable and a trust-base project is gone; not-judged paths in JSON are capped (issue 215 follow-up) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/226
* manifest-parse: a path that cannot be an ignorePaths entry is told to fix or rename the file by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/227
* Bench: record the public baseline after the non-registry-source rule by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/228
* Messages and notes bound the values they quote from a manifest or lockfile (issue 209) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/229
* Hygiene lint: machine paths, joined-word runs, commit and text modes, fail closed on unreadable files by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/231
* Release 0.24.0 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/233


**Full Changelog**: https://github.com/vaultcompasshq/dep-guard/compare/v0.23.1...v0.24.0
