---
title: Composer Audit to SARIF
date: 2026-12-06 06:29:53 +00:00
tags:
  - typisttech
  - GitHub Actions
draft: false
repo: https://github.com/typisttech/composer-audit-to-sarif-action
marketplace: https://github.com/marketplace/actions/composer-audit-to-sarif
version: v0.2.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action converts Composer audit reports into SARIF files, enabling code scanning in GitHub. It automates the conversion process and can be used to generate SARIF files based on either the lock file or installed packages. The action supports customizing paths, specifying the version of ComSARIF, and verifying attestation for enhanced security. Users can output the SARIF file path for further analysis.
---


Version updated for **https://github.com/typisttech/composer-audit-to-sarif-action** to version **v0.2.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/composer-audit-to-sarif) to find the latest changes.

## Action Summary

This GitHub Action converts Composer audit reports into SARIF files, enabling code scanning in GitHub. It automates the conversion process and can be used to generate SARIF files based on either the lock file or installed packages. The action supports customizing paths, specifying the version of ComSARIF, and verifying attestation for enhanced security. Users can output the SARIF file path for further analysis.

## What's Changed

# What's Changed

## :boom: Breaking

* Drop intel macOS support (#41) @tangrufus
* Install `comsarif` into `GITHUB_PATH` (#39) @tangrufus

## :jigsaw: Miscellaneous

* Apply coding style (#38) @tangrufus

## :memo: Documentation

* `pinact run -u README.md` (#46) @tangrufus
* Readme: Update examples to PHP v8.6 & pin Composer to v2 (#45) @tangrufus

## :white_check_mark: Tests

* Test: Drop `ubuntu-24.04` & `ubuntu-24.04-arm`; Upgrade `macos-26` -> `xcode-27` (#40) @tangrufus

## :wrench: Maintenance

* GitHib Actions: Run `zizmor` on `ubuntu-slim` (#37) @tangrufus
* Depandabot: Group `github-actions-dependencies` by names (#35) @tangrufus
* GitHub Actions: Align `dependabot-auto-merge` with `typisttech/.github` v8 (#32) @tangrufus

## :arrow_up: Dependencies

<details>
<summary>9 changes</summary>

* Bump zizmorcore/zizmor-action in / (#49) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump zizmorcore/zizmor-action in / (#48) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump actions/create-github-app-token in / (#47) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump release-drafter/release-drafter in / (#44) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump zizmorcore/zizmor-action in / (#43) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump zizmorcore/zizmor-action in / (#42) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump zizmorcore/zizmor-action in / (#36) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump actions/create-github-app-token from 3.2.0 to 3.3.0 (#34) [@dependabot[bot]](https://github.com/apps/dependabot)
* Bump release-drafter/release-drafter from 7.9.0 to 7.10.0 (#33) [@dependabot[bot]](https://github.com/apps/dependabot)
</details>

**Full Changelog**: https://github.com/typisttech/composer-audit-to-sarif-action/compare/v0.1.5...v0.2.0

