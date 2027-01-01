---
title: Code Review Assistant (CRA)
date: 2027-01-01 09:22:42 +00:00
tags:
  - daniel-munoz
  - GitHub Actions
draft: false
repo: https://github.com/daniel-munoz/code-review-assistant
marketplace: https://github.com/marketplace/actions/code-review-assistant-cra
version: v1.7.1
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action analyzes codebases to provide actionable insights on various metrics like code quality, complexity, maintainability, test coverage, and dependencies. It supports multiple programming languages with automatic language detection and can handle both pull requests and repositories. Users can specify the languages to analyze and configure various settings such as fail-on threshold and output format.
---


Version updated for **https://github.com/daniel-munoz/code-review-assistant** to version **v1.7.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/code-review-assistant-cra) to find the latest changes.

## Action Summary

This GitHub Action analyzes codebases to provide actionable insights on various metrics like code quality, complexity, maintainability, test coverage, and dependencies. It supports multiple programming languages with automatic language detection and can handle both pull requests and repositories. Users can specify the languages to analyze and configure various settings such as fail-on threshold and output format.

## What's Changed

# Release Notes - v1.7.1

This release gets the action ready for the GitHub Marketplace. CRA itself works the same as in v1.7.0.

## GitHub Action

- The action is now called **Code Review Assistant (CRA)** (#195). Your workflows don't change: they still use `daniel-munoz/code-review-assistant@v1`
- The README has a workflow to copy near the top
- For questions, bugs and ideas, the new Support section points to the repository's issues

## Upgrading

Nothing to do. `@v1` moves to this version by itself. Coming from v1.6.0 or older? Read the [v1.7.0 release notes](https://github.com/daniel-munoz/code-review-assistant/releases/tag/v1.7.0) first.

## Known Limitations

These are the same as in v1.7.0. The `--project` flag for `trends --commits` (#178) is now planned for v1.7.2. Until then, put `project: all` in the config file.

## Installation

```bash
go install github.com/daniel-munoz/code-review-assistant@v1.7.1
```

Requires Go 1.24+ and a C compiler (CGO) for tree-sitter.

