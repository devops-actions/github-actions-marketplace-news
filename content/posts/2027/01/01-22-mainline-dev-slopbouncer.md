---
title: "Slopbouncer"
date: 2027-01-01 22:38:31 +00:00
tags:
  - "mainline-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/mainline-dev/slopbouncer"
marketplace: "https://github.com/marketplace/actions/slopbouncer"
version: "v0.8.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "SlopBouncer is a tool that acts as a commit hook for Git repositories, monitoring Ruby and Python tests. It ensures that any changes made to test files do not weaken the checks performed by existing tests. The action stops commits that alter or remove existing assertions, skipping or leaving assertions empty, or change what test checks. It provides clear feedback on each stop through comments in the commit message, allowing developers to understand why a particular change was blocked."
---


Version updated for **https://github.com/mainline-dev/slopbouncer** to version **v0.8.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slopbouncer) to find the latest changes.

## Action Summary

SlopBouncer is a tool that acts as a commit hook for Git repositories, monitoring Ruby and Python tests. It ensures that any changes made to test files do not weaken the checks performed by existing tests. The action stops commits that alter or remove existing assertions, skipping or leaving assertions empty, or change what test checks. It provides clear feedback on each stop through comments in the commit message, allowing developers to understand why a particular change was blocked.

## What's Changed

Slopbouncer stops a commit that makes an existing test check less, until the
commit message says why. It reads Ruby tests (Minitest, RSpec) and Python
tests (pytest, unittest), and never runs them.

This release

- The GitHub Action no longer fails a job by default. When a test checks less
  and no commit message says why, it puts a warning on the run and lists each
  finding in the job's summary. Set `strict: true` to have it fail the job, as
  it did in 0.8.0.

Using the action

    - uses: actions/checkout@v5
      with:
        fetch-depth: 0
    - uses: mainline-dev/slopbouncer@v0.8.1

It checks a pull request's commits against the branch it is for, and a push's
commits against what was there before it.

**Full Changelog**: https://github.com/mainline-dev/slopbouncer/compare/v0.8.0...v0.8.1
