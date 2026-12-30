---
title: New dependency report
date: 2026-12-30 09:22:17 +00:00
tags:
  - zhom
  - GitHub Actions
draft: false
repo: https://github.com/zhom/gitdebt-dependency-action
marketplace: https://github.com/marketplace/actions/new-dependency-report
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action "New dependency report" automates the process of tracking and commenting on new dependencies added to a pull request. It uses gitdebt.com to gather data such as stars, commits, contributors, last commit dates, and star history charts for each new dependency added to npm, PyPI, Cargo, Go, Maven, NuGet, RubyGems, and GitHub Actions. The action ensures that only new dependencies are reported in the pull request comments, avoiding duplication. It also provides flexibility with parameters like `comment` and `max` to customize the reporting behavior.
---


Version updated for **https://github.com/zhom/gitdebt-dependency-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/new-dependency-report) to find the latest changes.

## Action Summary

The GitHub Action "New dependency report" automates the process of tracking and commenting on new dependencies added to a pull request. It uses gitdebt.com to gather data such as stars, commits, contributors, last commit dates, and star history charts for each new dependency added to npm, PyPI, Cargo, Go, Maven, NuGet, RubyGems, and GitHub Actions. The action ensures that only new dependencies are reported in the pull request comments, avoiding duplication. It also provides flexibility with parameters like `comment` and `max` to customize the reporting behavior.

## What's Changed

The first version: a comment on the pull request with the stars, commits, contributors and star history of each dependency that it adds.
