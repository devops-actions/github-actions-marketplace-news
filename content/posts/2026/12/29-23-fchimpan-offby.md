---
title: offby — Go Test Linter & Boundary Verifier
date: 2026-12-29 23:23:39 +00:00
tags:
  - fchimpan
  - GitHub Actions
draft: false
repo: https://github.com/fchimpan/offby
marketplace: https://github.com/marketplace/actions/offby-go-test-linter-boundary-verifier
version: v0.12.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:** `offby` is a Go test linter that automatically detects off-by-one errors and assertion gaps in unit tests, providing instant feedback on missing boundary values or condition flips. It uses Go's `-cover` tool to compile one instrumented test binary per package and reports missed checks and untested boundaries without running extra tests. The action supports various formats for outputting results, including GitHub Actions annotations, SARIF, JSON/NDJSON, and native SARIF for Code Scanning.
---


Version updated for **https://github.com/fchimpan/offby** to version **v0.12.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/offby-go-test-linter-boundary-verifier) to find the latest changes.

## Action Summary

**Summary:** `offby` is a Go test linter that automatically detects off-by-one errors and assertion gaps in unit tests, providing instant feedback on missing boundary values or condition flips. It uses Go's `-cover` tool to compile one instrumented test binary per package and reports missed checks and untested boundaries without running extra tests. The action supports various formats for outputting results, including GitHub Actions annotations, SARIF, JSON/NDJSON, and native SARIF for Code Scanning.

## What's Changed

## Changelog
* 2708d0efa2dd9fde1d96e6b8de6576455a212743 feat(report): show flip values, directions, and multi-site hints in terminal (#60)


