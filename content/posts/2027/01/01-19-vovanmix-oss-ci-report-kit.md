---
title: CI Report Kit (SARIF 2.1.0 & JUnit XML)
date: 2027-01-01 19:11:21 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/ci-report-kit
marketplace: https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml
version: v0.1.3
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  The `ci-report-kit` GitHub Action automates the creation, validation, merging, and conversion of SARIF (Static Analysis Results Interchange Format) and JUnit XML files. It provides tools to handle SARIF 2.1.0 and JUnit 1.0 formats, including automatic rule indexing, workspace path normalization, deduplication, bidirectional conversion between the two formats, and GitHub Actions annotations for error and warning messages.
---


Version updated for **https://github.com/vovanmix-oss/ci-report-kit** to version **v0.1.3**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ci-report-kit-sarif-2-1-0-junit-xml) to find the latest changes.

## Action Summary

The `ci-report-kit` GitHub Action automates the creation, validation, merging, and conversion of SARIF (Static Analysis Results Interchange Format) and JUnit XML files. It provides tools to handle SARIF 2.1.0 and JUnit 1.0 formats, including automatic rule indexing, workspace path normalization, deduplication, bidirectional conversion between the two formats, and GitHub Actions annotations for error and warning messages.

## What's Changed

Guards NaN/Infinity region coordinates and omitted-endLine endColumn clamping in SarifBuilder, adds validate --json and strict exit code 2 on CLI usage/IO/parse errors, ships llms.txt, rebuilds action/cli.mjs, and publishes directly to npm with SLSA provenance.
