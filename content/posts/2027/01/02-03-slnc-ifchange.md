---
title: "IfChange (slnc)"
date: 2027-01-02 03:00:23 +00:00
tags:
  - "slnc"
  - GitHub Actions
draft: false
repo: "https://github.com/slnc/ifchange"
marketplace: "https://github.com/marketplace/actions/ifchange-slnc"
version: "v0.3.4"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action checks for cross-file dependencies in your codebase by scanning for `LINT.IfChange` and `LINT.ThenChange` comments to ensure that changes made to one file are reflected in others. It helps catch errors where environment variables or configuration settings are modified without updating the corresponding code, ensuring consistency across multiple files and reducing the risk of deployment issues."
---


Version updated for **https://github.com/slnc/ifchange** to version **v0.3.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ifchange-slnc) to find the latest changes.

## Action Summary

This GitHub Action checks for cross-file dependencies in your codebase by scanning for `LINT.IfChange` and `LINT.ThenChange` comments to ensure that changes made to one file are reflected in others. It helps catch errors where environment variables or configuration settings are modified without updating the corresponding code, ensuring consistency across multiple files and reducing the risk of deployment issues.

## What's Changed

## [0.3.4](https://github.com/slnc/ifchange/compare/v0.3.3...v0.3.4) (2027-01-01)


### Bug Fixes

* check diffs and files that are not UTF-8 ([#72](https://github.com/slnc/ifchange/issues/72)) ([c246b13](https://github.com/slnc/ifchange/commit/c246b13e803763d1cf0cbbdc1ba74e34ac7350d5))
* confine reads to regular files in the repo ([#71](https://github.com/slnc/ifchange/issues/71)) ([a0612da](https://github.com/slnc/ifchange/commit/a0612da03ba690748b5f550b4a320d730a191b00))
* count changed binary files as changed targets ([#79](https://github.com/slnc/ifchange/issues/79)) ([2dc9451](https://github.com/slnc/ifchange/commit/2dc945109e8eefb84631f4793e6695bb0c3d1b84))
* find changed targets behind symbolic links ([#83](https://github.com/slnc/ifchange/issues/83)) ([f402783](https://github.com/slnc/ifchange/commit/f4027838ae1015ee7fce5c86c1a2bde80b0983e8))
* require Rust 1.88, which the dependencies need ([#80](https://github.com/slnc/ifchange/issues/80)) ([4133458](https://github.com/slnc/ifchange/commit/413345812d128dd8cfa8e3dccca3d78754325129))


### Performance

* make lint label checks linear ([#75](https://github.com/slnc/ifchange/issues/75)) ([b0b6107](https://github.com/slnc/ifchange/commit/b0b6107e640d44428adbab503ac39632453d0bbf))
* parse each scan target once ([#74](https://github.com/slnc/ifchange/issues/74)) ([2ec0b9b](https://github.com/slnc/ifchange/commit/2ec0b9b039cb0d1146b0a9f92b88b6bdc030b9ce))
* walk directories in parallel ([#76](https://github.com/slnc/ifchange/issues/76)) ([bee6f77](https://github.com/slnc/ifchange/commit/bee6f77c0ca0cc9751a2868e8ac194e6ea04ee6e))
