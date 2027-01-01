---
title: Runtime and Dependency Bump
date: 2027-01-01 17:36:49 +00:00
tags:
  - hayat01sh1da
  - GitHub Actions
draft: false
repo: https://github.com/hayat01sh1da/runtime-and-dependency-bump-action
marketplace: https://github.com/marketplace/actions/runtime-and-dependency-bump
version: v1.1.0
dependentsNumber: "17"
actionType: Composite
actionSummary: |
  The runtime and dependency bump GitHub Action keeps the Python, Ruby, and Node.js versions and their dependencies up-to-date from a scheduled workflow. It opens a pull request with release notes and dependency graphs each time an update is made. The action supports Python, Ruby, and Node.js, using `spreen-bump` for package management.
---


Version updated for **https://github.com/hayat01sh1da/runtime-and-dependency-bump-action** to version **v1.1.0**.

- This action is used across all versions by **17** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runtime-and-dependency-bump) to find the latest changes.

## Action Summary

The runtime and dependency bump GitHub Action keeps the Python, Ruby, and Node.js versions and their dependencies up-to-date from a scheduled workflow. It opens a pull request with release notes and dependency graphs each time an update is made. The action supports Python, Ruby, and Node.js, using `spreen-bump` for package management.

## What's Changed

`uses: hayat01sh1da/runtime-and-dependency-bump-action@v1` — powered by [`spreen-bump`](https://github.com/hayat01sh1da/spreen-bump) 1.0.0.

## 1. Changed

- Pull request titles and commit messages for `packages` read `Update pip Library Dependencies`, `Update Gem Dependencies` and `Update npm Package Dependencies`.
- They no longer end with `in <directory>`, which repeated what `title-prefix` says. Use `title-prefix` to tell several projects in one repository apart.

## 2. Related Packages

- Source code of the package: [hayat01sh1da/spreen-bump](https://github.com/hayat01sh1da/spreen-bump)
- [spreen-bump on PyPI](https://pypi.org/project/spreen-bump/)
- [spreen-bump on RubyGems](https://rubygems.org/gems/spreen-bump)
- [spreen-bump on npm](https://www.npmjs.com/package/spreen-bump)

## 3. Full Changelog

https://github.com/hayat01sh1da/runtime-and-dependency-bump-action/compare/v1.0.0...v1.1.0

