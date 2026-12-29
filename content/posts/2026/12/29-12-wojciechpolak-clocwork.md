---
title: clocwork lines of code
date: 2026-12-29 12:22:26 +00:00
tags:
  - wojciechpolak
  - GitHub Actions
draft: false
repo: https://github.com/wojciechpolak/clocwork
marketplace: https://github.com/marketplace/actions/clocwork-lines-of-code
version: v1.0.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action uses the `cloc` tool to count lines of code across a list of specified projects and generates combined reports for each language, project, and total. It supports various layouts and formats such as plain text, Markdown, HTML, SVG cards, and more. The action is designed to be flexible and can be used directly from a checkout or by specifying configuration files or repository URLs.
---


Version updated for **https://github.com/wojciechpolak/clocwork** to version **v1.0.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/clocwork-lines-of-code) to find the latest changes.

## Action Summary

This GitHub Action uses the `cloc` tool to count lines of code across a list of specified projects and generates combined reports for each language, project, and total. It supports various layouts and formats such as plain text, Markdown, HTML, SVG cards, and more. The action is designed to be flexible and can be used directly from a checkout or by specifying configuration files or repository URLs.

## What's Changed

The tool itself is unchanged from 1.0.1.

### Fixed

- A release reaches the Homebrew tap again. Homebrew now refuses to load a
  formula from an unofficial tap until it is trusted, which stopped the 1.0.1
  release at the audit of its own formula. The workflow now trusts that formula
  before auditing it.


