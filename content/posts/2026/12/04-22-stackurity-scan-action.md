---
title: Stackurity scan
date: 2026-12-04 22:42:13 +00:00
tags:
  - stackurity
  - GitHub Actions
draft: false
repo: https://github.com/stackurity/scan-action
marketplace: https://github.com/marketplace/actions/stackurity-scan
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of scanning a repository's dependencies for vulnerabilities using Stackurity, an automated security tool. It can be run with either a stored token or an ID token, allowing it to perform keyless CI scans without requiring secrets. The action supports setting various scan options and thresholds to fail on specific vulnerability levels, ensuring that the build fails if critical issues are detected.
---


Version updated for **https://github.com/stackurity/scan-action** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/stackurity-scan) to find the latest changes.

## Action Summary

This GitHub Action automates the process of scanning a repository's dependencies for vulnerabilities using Stackurity, an automated security tool. It can be run with either a stored token or an ID token, allowing it to perform keyless CI scans without requiring secrets. The action supports setting various scan options and thresholds to fail on specific vulnerability levels, ensuring that the build fails if critical issues are detected.

## What's Changed

Adds `policy` (`auto` or `off`, default `auto`): the scan checks your organisation's [policy gates](https://github.com/stackurity/stackurity/blob/main/docs/policy-gates.md#in-ci) once the server has evaluated it. Warn-mode violations are printed; a violation of an enforced policy fails the job with exit status 3, as `fail-on` does. `auto` is what the Stackurity CLI already does, so existing workflows are unchanged; `policy: off` skips the check. Releases of Stackurity before policy gates ignore the input. (#4)

Stackurity links in the README carry `ref=scan-action`. (#5)
