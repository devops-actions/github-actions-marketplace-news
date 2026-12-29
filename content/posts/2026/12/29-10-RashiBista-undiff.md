---
title: Undiff Check
date: 2026-12-29 10:42:41 +00:00
tags:
  - RashiBista
  - GitHub Actions
draft: false
repo: https://github.com/RashiBista/undiff
marketplace: https://github.com/marketplace/actions/undiff-check
version: v0.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action helps developers identify which lines of code in their changes would never be tested by running them in throwaway copies of their project without affecting the original files or relying on AI. It automates the process of finding out which parts of a change your tests would miss, providing insights into what new test cases should be added to cover these untested areas.
---


Version updated for **https://github.com/RashiBista/undiff** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/undiff-check) to find the latest changes.

## Action Summary

This GitHub Action helps developers identify which lines of code in their changes would never be tested by running them in throwaway copies of their project without affecting the original files or relying on AI. It automates the process of finding out which parts of a change your tests would miss, providing insights into what new test cases should be added to cover these untested areas.

## What's Changed

- Bump version to 0.1.1 (e97d5b6)
- Rename the Action to Undiff Check for the Marketplace (19e8440)
- Only publish to PyPI for full version tags (918ad1b)
- Add release workflow that publishes to PyPI on version tags (4f425de)
- Fix two tests that assumed Windows quoting and temp folder (e89c683)
- Add GitHub Action, agent instructions, CI and README (989d9a1)
- Add terminal, HTML, JSON and Markdown reports and the command line (3dfc169)
- Add the engine that undoes pieces and judges each one (04d2d6b)
- Run tests in throwaway copies of the project (04e7c25)
- Split changes into pieces, detect test commands and load settings (d5482fb)
