---
title: BFSG & WCAG 2.1 AA Accessibility Check
date: 2027-01-01 01:41:36 +00:00
tags:
  - zma-petterzhang
  - GitHub Actions
draft: false
repo: https://github.com/zma-petterzhang/bfsg-wcag-check-action
marketplace: https://github.com/marketplace/actions/bfsg-wcag-2-1-aa-accessibility-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks for common accessibility issues such as missing `<html lang>`, `<title>`, `<img>` alt attributes, form controls without labels or `aria-label`, empty buttons and links, viewport zoom lock, missing `<main>` landmark, and a missing Accessibility Statement link. It provides an average accessibility readiness score and outputs the number of critical errors found in the CI/CD pipeline.
---


Version updated for **https://github.com/zma-petterzhang/bfsg-wcag-check-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bfsg-wcag-2-1-aa-accessibility-check) to find the latest changes.

## Action Summary

This GitHub Action checks for common accessibility issues such as missing `<html lang>`, `<title>`, `<img>` alt attributes, form controls without labels or `aria-label`, empty buttons and links, viewport zoom lock, missing `<main>` landmark, and a missing Accessibility Statement link. It provides an average accessibility readiness score and outputs the number of critical errors found in the CI/CD pipeline.

## What's Changed

Zero-dependency German BFSG / EU EAA & WCAG 2.1 AA HTML accessibility check GitHub Action. Checks `<html lang>`, `<title>`, `<img>` alt, form labels, accessible button/link names, viewport zoom lock, `<main>` landmark, heading hierarchy, and `Barrierefreiheitserklärung` links. Preserves intentional decorative `alt=""`. Live web scanner & German statement generator: https://bfsg.minggela.com
