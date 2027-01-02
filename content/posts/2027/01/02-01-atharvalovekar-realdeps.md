---
title: "RealDeps - block hallucinated packages"
date: 2027-01-02 01:28:52 +00:00
tags:
  - "atharvalovekar"
  - GitHub Actions
draft: false
repo: "https://github.com/atharvalovekar/realdeps"
marketplace: "https://github.com/marketplace/actions/realdeps-block-hallucinated-packages"
version: "v1.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "RealDeps is a GitHub Action that automates the detection of risky new dependencies in pull requests and commits before they are installed. It checks the names of packages added to a project against existing records on PyPI or npm, looking for suspicious package names like typosquatting attempts. RealDeps provides detailed feedback on each finding, including why it was blocked or warned, and generates annotations on the changed lines in the pull request."
---


Version updated for **https://github.com/atharvalovekar/realdeps** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/realdeps-block-hallucinated-packages) to find the latest changes.

## Action Summary

RealDeps is a GitHub Action that automates the detection of risky new dependencies in pull requests and commits before they are installed. It checks the names of packages added to a project against existing records on PyPI or npm, looking for suspicious package names like typosquatting attempts. RealDeps provides detailed feedback on each finding, including why it was blocked or warned, and generates annotations on the changed lines in the pull request.

## What's Changed

Renamed from DepGuard to RealDeps. Same checks: blocks made-up, look-alike, brand-new and install-script PyPI and npm packages before a pull request merges. Use atharvalovekar/realdeps@v1.1.0.
