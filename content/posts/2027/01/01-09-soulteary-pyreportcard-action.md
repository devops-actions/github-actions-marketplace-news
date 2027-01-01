---
title: Python Report Card
date: 2027-01-01 09:38:57 +00:00
tags:
  - soulteary
  - GitHub Actions
draft: false
repo: https://github.com/soulteary/pyreportcard-action
marketplace: https://github.com/marketplace/actions/python-report-card
version: v1.0.6
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Python Report Card GitHub Action generates local Python quality reports using Ruff, Bandit, Radon, and optionally mypy analyzers. It outputs a JSON, Markdown, and SVG badge directly to the workspace without needing a hosted service. The action uses a Go CLI compiled from the specified revision, with options for different analysis modes and configuration files.
---


Version updated for **https://github.com/soulteary/pyreportcard-action** to version **v1.0.6**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/python-report-card) to find the latest changes.

## Action Summary

The Python Report Card GitHub Action generates local Python quality reports using Ruff, Bandit, Radon, and optionally mypy analyzers. It outputs a JSON, Markdown, and SVG badge directly to the workspace without needing a hosted service. The action uses a Go CLI compiled from the specified revision, with options for different analysis modes and configuration files.

## What's Changed

## Changes

- Update the Go toolchain to 1.27.5 and pin Go Report Card v1.1.8.
- Share the read-only CI checks between branch builds and tagged releases. Only the default branch writes the report badge.
- Use Ruff 0.17.8. Keep mypy 1.20.2 to support projects targeting Python 3.9.

[Full comparison](https://github.com/soulteary/pyreportcard-action/compare/v1.0.5...v1.0.6)

