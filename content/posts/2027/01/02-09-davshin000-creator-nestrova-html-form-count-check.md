---
title: "Nestrova HTML Form Count Check"
date: 2027-01-02 09:08:36 +00:00
tags:
  - "davshin000-creator"
  - GitHub Actions
draft: false
repo: "https://github.com/davshin000-creator/nestrova-html-form-count-check"
marketplace: "https://github.com/marketplace/actions/nestrova-html-form-count-check"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks for changes in the number of form elements between two UTF-8 HTML files before a merge. It automates the process of identifying potential regressions in form counts during pull requests, helping developers maintain consistency across their projects."
---


Version updated for **https://github.com/davshin000-creator/nestrova-html-form-count-check** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/nestrova-html-form-count-check) to find the latest changes.

## Action Summary

This GitHub Action checks for changes in the number of form elements between two UTF-8 HTML files before a merge. It automates the process of identifying potential regressions in form counts during pull requests, helping developers maintain consistency across their projects.

## What's Changed

Initial public release of the limited HTML form-count checker.

- Compare static form-related counts in baseline and candidate UTF-8 HTML files.
- Exit with 0 for matching counts, 1 for changed counts, and 2 for invalid input.
- Python 3 standard library only; no external network calls by the checker.
- MIT-licensed limited implementation.

Validation: GitHub-hosted Linux smoke tests passed for matching counts, detected changes and invalid input. This is a static regression check, not a functional, visual, accessibility or backend test.

