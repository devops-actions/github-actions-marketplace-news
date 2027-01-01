---
title: Composer Audit to SARIF
date: 2027-01-01 03:11:20 +00:00
tags:
  - typisttech
  - GitHub Actions
draft: false
repo: https://github.com/typisttech/composer-audit-to-sarif-action
marketplace: https://github.com/marketplace/actions/composer-audit-to-sarif
version: v0.2.1
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The Composer Audit to SARIF Action converts Composer audit reports into SARIF files, which can be used by various tools and platforms for code scanning. It automates the process of analyzing dependencies and security vulnerabilities in projects using Composer, providing a standardized format for reporting findings. The action solves problems related to integrating dependency audits with static analysis tools by generating SARIF-compliant reports.
---


Version updated for **https://github.com/typisttech/composer-audit-to-sarif-action** to version **v0.2.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/composer-audit-to-sarif) to find the latest changes.

## Action Summary

The Composer Audit to SARIF Action converts Composer audit reports into SARIF files, which can be used by various tools and platforms for code scanning. It automates the process of analyzing dependencies and security vulnerabilities in projects using Composer, providing a standardized format for reporting findings. The action solves problems related to integrating dependency audits with static analysis tools by generating SARIF-compliant reports.

## What's Changed

# What's Changed

* Keep the ComSARIF download pattern local to the download step (#66) @tangrufus

## :bug: Bug Fixes

* Skip ComSARIF version reporting when installation fails (#65) @tangrufus
* Use `inputs.github-token` for ComSARIF release download (#61) @tangrufus
* Surface the conversion error annotation (#55) @tangrufus
* Allow repeated action invocations in one job (#54) @tangrufus

## :memo: Documentation

* Point the README license badge at main (#67) @tangrufus
* Use a full checkout for installed-package audits (#60) @tangrufus
* Use a published ComSARIF version in examples (#62) @tangrufus

## :arrow_up: Dependencies

* Bump release-drafter/release-drafter in / (#51) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump actions/create-github-app-token in / (#50) [@dependabot[bot]](https://github.com/apps/dependabot)

**Full Changelog**: https://github.com/typisttech/composer-audit-to-sarif-action/compare/v0.2.0...v0.2.1

