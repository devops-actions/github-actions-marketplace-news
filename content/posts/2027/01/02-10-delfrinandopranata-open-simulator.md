---
title: "open-simulator"
date: 2027-01-02 10:06:32 +00:00
tags:
  - "delfrinandopranata"
  - GitHub Actions
draft: false
repo: "https://github.com/delfrinandopranata/open-simulator"
marketplace: "https://github.com/marketplace/actions/open-simulator"
version: "v1.247.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates the process of simulating user interactions on web pages. It runs these simulations using various browsers like Chrome and emulators for iOS and Android devices, allowing users to test their applications in a controlled environment without needing an internet connection or server setup."
---


Version updated for **https://github.com/delfrinandopranata/open-simulator** to version **v1.247.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/open-simulator) to find the latest changes.

## Action Summary

This GitHub Action automates the process of simulating user interactions on web pages. It runs these simulations using various browsers like Chrome and emulators for iOS and Android devices, allowing users to test their applications in a controlled environment without needing an internet connection or server setup.

## What's Changed

## New

- Find numbers and codes that nobody can copy, with assertSelectable (#486) (996835d)
- Find maps and frames that nobody gets past, with assertScrolls (#487) (518e9bc)

## Compatibility

Compatible with earlier 1.x versions.

Worth checking when you upgrade:

- new step `assertSelectable`, which `suggest` also tries on pages with codes, IBANs or order numbers; leave it out with `without: [assertSelectable]`
- new step `assertScrolls` for Chromium, which `suggest` also tries on pages with a large map, frame or box; leave it out with `without: [assertScrolls]`

Android, Chrome, Firefox and WebKit are tested before every release. iOS is tested every week and when its code changes.

## Install

```bash
npx -y github:delfrinandopranata/open-simulator#v1.247.0 --version
```

[All changes since v1.246.0](https://github.com/delfrinandopranata/open-simulator/compare/v1.246.0...v1.247.0)

Built from 518e9bcaa303a4b4079ccfe647699c4c1ffe6969. [Tests of this exact package](https://github.com/delfrinandopranata/open-simulator/actions/runs/53265233086).

SHA-256 of the package: `a7e3f2946cc33e70961fa9bee24b9b28933cbb778de710563ad269111266f89a`

<!-- open-simulator-source: 518e9bcaa303a4b4079ccfe647699c4c1ffe6969 -->

