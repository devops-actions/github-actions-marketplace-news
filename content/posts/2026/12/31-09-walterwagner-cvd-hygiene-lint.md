---
title: CVD Hygiene Lint
date: 2026-12-31 09:11:23 +00:00
tags:
  - walterwagner
  - GitHub Actions
draft: false
repo: https://github.com/walterwagner/cvd-hygiene-lint
marketplace: https://github.com/marketplace/actions/cvd-hygiene-lint
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `cvd-hygiene-lint`, is a pre-submission hygiene linter designed to prevent potential security and technical issues in Coordinated Vulnerability Disclosure (CVD) reports, unified `.patch` diffs, and submission `.zip` bundles. It checks for workspace and identity leaks, accidental credentials, CVSS v3.1 verification, unified diff hygiene, ZIP archive safety, and emits text, JSON, Markdown, and SARIF v2.1.0 outputs. The action can be used to lint reports and patches, validate patches against a target checkout, emit summary tables for GitHub Steps or PR comments, and fail on warnings with strict mode. It is available as a standalone tool or through GitHub Actions.
---


Version updated for **https://github.com/walterwagner/cvd-hygiene-lint** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cvd-hygiene-lint) to find the latest changes.

## Action Summary

This GitHub Action, `cvd-hygiene-lint`, is a pre-submission hygiene linter designed to prevent potential security and technical issues in Coordinated Vulnerability Disclosure (CVD) reports, unified `.patch` diffs, and submission `.zip` bundles. It checks for workspace and identity leaks, accidental credentials, CVSS v3.1 verification, unified diff hygiene, ZIP archive safety, and emits text, JSON, Markdown, and SARIF v2.1.0 outputs. The action can be used to lint reports and patches, validate patches against a target checkout, emit summary tables for GitHub Steps or PR comments, and fail on warnings with strict mode. It is available as a standalone tool or through GitHub Actions.

## What's Changed

## What's Changed
* ci: add CodeQL security-extended analysis for Go by @walterwagner in https://github.com/walterwagner/cvd-hygiene-lint/pull/3
* feat: add Markdown PR summary output (v0.2.0) by @walterwagner in https://github.com/walterwagner/cvd-hygiene-lint/pull/4

## New Contributors
* @walterwagner made their first contribution in https://github.com/walterwagner/cvd-hygiene-lint/pull/3

**Full Changelog**: https://github.com/walterwagner/cvd-hygiene-lint/compare/v0.1.0...v0.2.0
