---
title: Float Underflow Audit Gate
date: 2026-12-09 06:45:40 +00:00
tags:
  - zuhalsicim
  - GitHub Actions
draft: false
repo: https://github.com/zuhalsicim/mixed-precision-stencils
marketplace: https://github.com/marketplace/actions/float-underflow-audit-gate
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `mixed-precision-stencils` focuses on identifying where single precision (float32) arithmetic in climate-model-style stencils is safe, where it breaks, and which mixed-precision fixes can restore double-precision results. The action measures errors by comparing against known exact solutions to ensure accuracy. It provides a summary of the project's findings, including test cases with known exact solutions, error rates, and performance metrics.
---


Version updated for **https://github.com/zuhalsicim/mixed-precision-stencils** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/float-underflow-audit-gate) to find the latest changes.

## Action Summary

The GitHub Action `mixed-precision-stencils` focuses on identifying where single precision (float32) arithmetic in climate-model-style stencils is safe, where it breaks, and which mixed-precision fixes can restore double-precision results. The action measures errors by comparing against known exact solutions to ensure accuracy. It provides a summary of the project's findings, including test cases with known exact solutions, error rates, and performance metrics.

## What's Changed

## What's Changed
* Add float underflow audit gate, CLI, and GitHub Action by @zuhalsicim in https://github.com/zuhalsicim/mixed-precision-stencils/pull/13


**Full Changelog**: https://github.com/zuhalsicim/mixed-precision-stencils/compare/v1.0.1...v1.1.0
