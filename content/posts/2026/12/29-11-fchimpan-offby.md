---
title: offby — Go Test Linter & Boundary Verifier
date: 2026-12-29 11:51:03 +00:00
tags:
  - fchimpan
  - GitHub Actions
draft: false
repo: https://github.com/fchimpan/offby
marketplace: https://github.com/marketplace/actions/offby-go-test-linter-boundary-verifier
version: v0.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The action `offby` is a Go test linter that catches off-by-one errors and assertion gaps in unit tests. It provides fast, precise feedback by compiling a single instrumented binary per package and analyzing the execution of each line to identify which boundary values were never tested or conditions flipped yet passed. The action supports linting entire repositories, specific files, or lines, and can generate reports in multiple formats for use with GitHub Actions, SARIF, and JSON/NDJSON.
---


Version updated for **https://github.com/fchimpan/offby** to version **v0.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/offby-go-test-linter-boundary-verifier) to find the latest changes.

## Action Summary

The action `offby` is a Go test linter that catches off-by-one errors and assertion gaps in unit tests. It provides fast, precise feedback by compiling a single instrumented binary per package and analyzing the execution of each line to identify which boundary values were never tested or conditions flipped yet passed. The action supports linting entire repositories, specific files, or lines, and can generate reports in multiple formats for use with GitHub Actions, SARIF, and JSON/NDJSON.

## What's Changed

## Changelog
* 36226361b916f19b2c14e7c42298e139e2cecaa2 feat(cache): add go test-compatible two-level verification cache (#59)


