---
title: LoRAScope LoRA Adapter SVD Audit
date: 2026-12-29 23:39:11 +00:00
tags:
  - Smartkamel
  - GitHub Actions
draft: false
repo: https://github.com/Smartkamel/lorascope
marketplace: https://github.com/marketplace/actions/lorascope-lora-adapter-svd-audit
version: v0.1.3
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `lorascope` is a fast, CPU-only diagnostic tool for LoRA and PEFT adapters that provides precise low-rank SVD analysis and checkpoint diffing without loading the base model. It addresses issues like rank collapse, untrained weights, FP16 overflow/underflow, and checkpoint drift, offering users quick insights into adapter effectiveness and stability.
---


Version updated for **https://github.com/Smartkamel/lorascope** to version **v0.1.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lorascope-lora-adapter-svd-audit) to find the latest changes.

## Action Summary

`lorascope` is a fast, CPU-only diagnostic tool for LoRA and PEFT adapters that provides precise low-rank SVD analysis and checkpoint diffing without loading the base model. It addresses issues like rank collapse, untrained weights, FP16 overflow/underflow, and checkpoint drift, offering users quick insights into adapter effectiveness and stability.

## What's Changed

Adds a composite GitHub Action (`action.yml`) for running exact CPU SVD diagnostics on LoRA adapters in CI pipelines, catching rank collapse, dead zero layers, and fp16 overflow with optional HTML report output (`Smartkamel/lorascope@v0.1.3`).

