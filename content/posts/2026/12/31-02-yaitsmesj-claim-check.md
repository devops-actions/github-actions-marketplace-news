---
title: claim-check verify AI-built code
date: 2026-12-31 02:42:27 +00:00
tags:
  - yaitsmesj
  - GitHub Actions
draft: false
repo: https://github.com/yaitsmesj/claim-check
marketplace: https://github.com/marketplace/actions/claim-check-verify-ai-built-code
version: v0.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Claim-check is an AI tool designed to verify AI-generated code against user requests by splitting claims into smaller parts and testing each one with ordinary code. It helps identify discrepancies between the requested functionality and the actual implementation. Additionally, it provides a multi-model review feature to track which AI models and individuals have reviewed changes, highlighting files that nobody has checked or those that are risky. This tool can be used alongside traditional unit tests but does not replace them.**
---


Version updated for **https://github.com/yaitsmesj/claim-check** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/claim-check-verify-ai-built-code) to find the latest changes.

## Action Summary

**Claim-check is an AI tool designed to verify AI-generated code against user requests by splitting claims into smaller parts and testing each one with ordinary code. It helps identify discrepancies between the requested functionality and the actual implementation. Additionally, it provides a multi-model review feature to track which AI models and individuals have reviewed changes, highlighting files that nobody has checked or those that are risky. This tool can be used alongside traditional unit tests but does not replace them.**

## What's Changed

A claim that compares two versions of a library could pass when it should not. This version fixes that.

**Fixed**

- Two versions of a library no longer pass as the same. A program that a claim starts used to see the Python packages installed next to claim-check, and could load those in place of its own. If you compare two versions, run those claims again ([#75](https://github.com/yaitsmesj/claim-check/issues/75)).

**What may change for you**

- A program that a claim starts now gets your own `PYTHONPATH`, without the folder of the claims file. A Python adapter in another folder, such as `tools/adapter.py`, may need that folder in `PYTHONPATH` to import your code. `python:module:function` works as before.


## What's Changed
* Run the Mac tests apart, so a missing Mac does not turn the badge red by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/79
* Add PyPI publishing workflow by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/81
* Clarify release and contribution docs by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/82
* Keep claim-check's packages out of started programs by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/84
* Release 0.2.1 by @yaitsmesj in https://github.com/yaitsmesj/claim-check/pull/85


**Full Changelog**: https://github.com/yaitsmesj/claim-check/compare/v0.2.0...v0.2.1
