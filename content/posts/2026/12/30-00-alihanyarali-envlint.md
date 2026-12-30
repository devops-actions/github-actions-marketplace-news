---
title: EnvLint Secret & Dotenv Guard
date: 2026-12-30 00:59:54 +00:00
tags:
  - alihanyarali
  - GitHub Actions
draft: false
repo: https://github.com/alihanyarali/envlint
marketplace: https://github.com/marketplace/actions/envlint-secret-dotenv-guard
version: v0.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `envlint` GitHub Action automates the validation of `.env` files against their corresponding `.env.example` files and scans source files for hardcoded secrets. It provides zero-dependency, zero runtime setup, and supports features like `.env` parity checks, secret scanning, and CI reporting in JSON and SARIF formats.
---


Version updated for **https://github.com/alihanyarali/envlint** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/envlint-secret-dotenv-guard) to find the latest changes.

## Action Summary

The `envlint` GitHub Action automates the validation of `.env` files against their corresponding `.env.example` files and scans source files for hardcoded secrets. It provides zero-dependency, zero runtime setup, and supports features like `.env` parity checks, secret scanning, and CI reporting in JSON and SARIF formats.

## What's Changed

## What's Changed
- **\--github-summary\** (#19 by @ramlokesh05): Appends a Markdown table of error/warning counts per file to \GITHUB_STEP_SUMMARY\, escaping filenames and omitting secret values.
- **\-q\ / \--quiet\** (#15 by @Sabdikay): Suppresses output on clean scans across all formats.
- **CI docs** (#11 by @osamaPY, #17 by @Sabdikay): Added GitLab CI, Bitbucket Pipelines, CircleCI, and Azure Pipelines examples to README.
- **API export**: Re-exported \	oGitHubSummary\ from \src/index.js\ and added its TypeScript declaration in \src/index.d.ts\.

**Full Changelog**: https://github.com/alihanyarali/envlint/compare/v0.4.0...v0.5.0
