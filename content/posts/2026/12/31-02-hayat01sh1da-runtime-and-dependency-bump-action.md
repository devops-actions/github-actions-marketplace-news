---
title: Runtime and Dependency Bump
date: 2026-12-31 02:43:35 +00:00
tags:
  - hayat01sh1da
  - GitHub Actions
draft: false
repo: https://github.com/hayat01sh1da/runtime-and-dependency-bump-action
marketplace: https://github.com/marketplace/actions/runtime-and-dependency-bump
version: v0.1.0
dependentsNumber: "17"
actionType: Composite
actionSummary: |
  This GitHub Action automates keeping the Python or Ruby version of a repository up to date by regularly updating and bumping dependencies. It periodically checks the latest versions, compares them with the pinned versions in the `.python-version` or `.ruby-version` files, and generates pull requests for any changes with release notes and dependency graphs. The action is configured via YAML input parameters, allowing for customization such as language, command to execute, directory, skip-toolchain mode, and more.
---


Version updated for **https://github.com/hayat01sh1da/runtime-and-dependency-bump-action** to version **v0.1.0**.

- This action is used across all versions by **17** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runtime-and-dependency-bump) to find the latest changes.

## Action Summary

This GitHub Action automates keeping the Python or Ruby version of a repository up to date by regularly updating and bumping dependencies. It periodically checks the latest versions, compares them with the pinned versions in the `.python-version` or `.ruby-version` files, and generates pull requests for any changes with release notes and dependency graphs. The action is configured via YAML input parameters, allowing for customization such as language, command to execute, directory, skip-toolchain mode, and more.

## What's Changed

First release of the **Runtime and Dependency Bump** composite action: `uses: hayat01sh1da/runtime-and-dependency-bump-action@v0.1.0` — powered by `spreen-bump`, published [on PyPI](https://pypi.org/project/spreen-bump/) and [on RubyGems](https://rubygems.org/gems/spreen-bump).

## 1. Added

* Composite action that keeps the pinned Python or Ruby version (`command: runtime`), or the pip libraries or gems (`command: packages`), of a repository up to date.
* `pull-request: 'true'` opens or updates a signed pull request that explains the changes; `token`, `branch`, `title-prefix`, `reviewers` and `assignees` shape it. By default the changes stay in the working tree.
* Inputs `directory`, `skip-toolchain` and `label`, which mirror the CLI options.
* Outputs `changed`, `old`, `new`, `body-path`, `pull-request-number` and `pull-request-url`.

## 2. Full Changelog

https://github.com/hayat01sh1da/runtime-and-dependency-bump-action/commits/v0.1.0

