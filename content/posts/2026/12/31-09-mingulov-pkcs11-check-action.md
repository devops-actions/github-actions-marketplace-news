---
title: pkcs11-check
date: 2026-12-31 09:53:42 +00:00
tags:
  - mingulov
  - GitHub Actions
draft: false
repo: https://github.com/mingulov/pkcs11-check-action
marketplace: https://github.com/marketplace/actions/pkcs11-check
version: v1.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action uses the `pkcs11-check` tool to test PKCS#11 modules in CI/CD pipelines. It automates the process of verifying module setup and functionality, including smoke checks, stress tests, fuzzing, and slow performance. The action helps identify issues and ensures that pull requests do not degrade system security or cause failures.
---


Version updated for **https://github.com/mingulov/pkcs11-check-action** to version **v1.3.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pkcs11-check) to find the latest changes.

## Action Summary

This GitHub Action uses the `pkcs11-check` tool to test PKCS#11 modules in CI/CD pipelines. It automates the process of verifying module setup and functionality, including smoke checks, stress tests, fuzzing, and slow performance. The action helps identify issues and ensures that pull requests do not degrade system security or cause failures.

## What's Changed

**Before you update:** this version needs pkcs11-check 0.5.1 or later. With `@v1` you get it automatically. If your workflow pins `pkcs11-check-version: "0.5.0"`, the step stops with an error: set the pin to `0.5.1`, or stay with `mingulov/pkcs11-check-action@v1.2.0`.

- **A page about your module:** pkcs11-check makes it, and the action shows it: the problems by cause, the token with its flags and limits, each mechanism with its results, and what changed.
- **`since`:** show the changes since the last release while `baseline` compares with the branch.
- **`baseline: release`** takes the highest version, also from tags without `v` such as `2.7.0`, and no longer the newest date. A branch such as `3.5.x` is compared with the last 3.5, not with 3.6.
- **Any tag form and number of tags:** `release:openssl-*`, `release:NSS_*_RTM`. The warning names the release that has no report.
- **`since-name`** names an older report that you give as a path. The new example `compare-with-version.yml` compares with one fixed version.
- **Faster start:** a pinned `uv` installs pkcs11-check. Jobs with their own settings for pip keep pip.

Some verdicts of pkcs11-check 0.5.1 changed, so look at your list of known failures. The files `profile.txt` and `profile-differences.txt` are gone from the report: the page has their content.

