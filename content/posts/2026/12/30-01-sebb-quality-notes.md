---
title: Quality Notes
date: 2026-12-30 01:56:52 +00:00
tags:
  - sebb
  - GitHub Actions
draft: false
repo: https://github.com/sebb/quality-notes
marketplace: https://github.com/marketplace/actions/quality-notes
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action tracks and compares code quality evolution, using native Git notes to store metrics such as coverage, complexity, type coverage, and CRAP index. It automates the process of collecting these metrics from PHPUnit Clover XML and PHP AST source analysis and provides a way to compare them across commits or pull requests. The action supports multiple metrics and error tracking tools like PHPStan, Psalm, and Deptrac.
---


Version updated for **https://github.com/sebb/quality-notes** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quality-notes) to find the latest changes.

## Action Summary

This GitHub Action tracks and compares code quality evolution, using native Git notes to store metrics such as coverage, complexity, type coverage, and CRAP index. It automates the process of collecting these metrics from PHPUnit Clover XML and PHP AST source analysis and provides a way to compare them across commits or pull requests. The action supports multiple metrics and error tracking tools like PHPStan, Psalm, and Deptrac.

## What's Changed

## What's Changed
* Stop GITLAB_TOKEN from shadowing CI_JOB_TOKEN for git pushes (#66) by @sebb in https://github.com/sebb/quality-notes/pull/67
* Upgrade GitHub Actions to Node 24 versions by @sebb in https://github.com/sebb/quality-notes/pull/68


**Full Changelog**: https://github.com/sebb/quality-notes/compare/v0.7.0...v0.8.0
