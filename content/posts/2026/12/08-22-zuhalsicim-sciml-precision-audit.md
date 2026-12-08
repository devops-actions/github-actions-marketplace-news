---
title: SciML Precision Audit Gate
date: 2026-12-08 22:36:14 +00:00
tags:
  - zuhalsicim
  - GitHub Actions
draft: false
repo: https://github.com/zuhalsicim/sciml-precision-audit
marketplace: https://github.com/marketplace/actions/sciml-precision-audit-gate
version: v0.2.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `sciml-precision-audit` GitHub Action measures the physical failures of quantized PyTorch scientific machine learning surrogates by evaluating invariant gates such as global MAE, layer-group quantization attribution, selective fp32 guarding, and sweep monotonicity. It identifies which submodule group causes drift and keeps only that sensitive prefix in fp32 while quantizing the rest of the network.
---


Version updated for **https://github.com/zuhalsicim/sciml-precision-audit** to version **v0.2.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sciml-precision-audit-gate) to find the latest changes.

## Action Summary

The `sciml-precision-audit` GitHub Action measures the physical failures of quantized PyTorch scientific machine learning surrogates by evaluating invariant gates such as global MAE, layer-group quantization attribution, selective fp32 guarding, and sweep monotonicity. It identifies which submodule group causes drift and keeps only that sensitive prefix in fp32 while quantizing the rest of the network.

## What's Changed

## What's Changed
* Add GitHub Action gate and JSON audit mode (v0.2.2) by @zuhalsicim in https://github.com/zuhalsicim/sciml-precision-audit/pull/11


**Full Changelog**: https://github.com/zuhalsicim/sciml-precision-audit/compare/v0.2.1...v0.2.2
