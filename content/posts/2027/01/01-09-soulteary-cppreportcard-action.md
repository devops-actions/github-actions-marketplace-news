---
title: C++ Report Card
date: 2027-01-01 09:37:46 +00:00
tags:
  - soulteary
  - GitHub Actions
draft: false
repo: https://github.com/soulteary/cppreportcard-action
marketplace: https://github.com/marketplace/actions/c-report-card
version: v1.0.6
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The C++ Report Card GitHub Action is a local tool that performs static analysis on C/C++ code using clang-format, Cppcheck, and clang-tidy. It generates JSON, Markdown, and SVG badges to assess the code quality. The action runs on Linux CMake projects and can be used in CI/CD pipelines to enforce coding standards before deployment.
---


Version updated for **https://github.com/soulteary/cppreportcard-action** to version **v1.0.6**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/c-report-card) to find the latest changes.

## Action Summary

The C++ Report Card GitHub Action is a local tool that performs static analysis on C/C++ code using clang-format, Cppcheck, and clang-tidy. It generates JSON, Markdown, and SVG badges to assess the code quality. The action runs on Linux CMake projects and can be used in CI/CD pipelines to enforce coding standards before deployment.

## What's Changed

## Changes

- Update the Go toolchain to 1.27.5 and pin Go Report Card v1.1.8.
- Share the read-only CI checks between branch builds and tagged releases. Only the default branch writes the report badge.
- Supersedes the v1.0.5 tag, which did not produce a release.

[Full comparison](https://github.com/soulteary/cppreportcard-action/compare/v1.0.4...v1.0.6)

