---
title: GitHub Wiki Organiser
date: 2027-01-01 10:14:45 +00:00
tags:
  - hayat01sh1da
  - GitHub Actions
draft: false
repo: https://github.com/hayat01sh1da/github-wiki-organiser-action
marketplace: https://github.com/marketplace/actions/github-wiki-organiser
version: v1.0.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The GitHub Wiki Organiser action automates the process of organizing a GitHub wiki by regenerating the `Home.md` and `_Sidebar.md` files, grouping them based on the owner or category declared in each page. The action uses the `spreen-wiki` package to perform this task. It checks out the wiki repository, runs the `wiki-organise` CLI, and pushes the changes if there are any differences. Optionally, it can notify Slack when updates are made.
---


Version updated for **https://github.com/hayat01sh1da/github-wiki-organiser-action** to version **v1.0.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-wiki-organiser) to find the latest changes.

## Action Summary

The GitHub Wiki Organiser action automates the process of organizing a GitHub wiki by regenerating the `Home.md` and `_Sidebar.md` files, grouping them based on the owner or category declared in each page. The action uses the `spreen-wiki` package to perform this task. It checks out the wiki repository, runs the `wiki-organise` CLI, and pushes the changes if there are any differences. Optionally, it can notify Slack when updates are made.

## What's Changed

First stable release of the action: `uses: hayat01sh1da/github-wiki-organiser-action@v1` — powered by [`spreen-wiki`](https://github.com/hayat01sh1da/spreen-wiki) 1.0.0.

## 1. Added

- The floating tag `v1` always points at the latest 1.x release.

## 2. Changed

- Bumped the pinned [`spreen-wiki`](https://github.com/hayat01sh1da/spreen-wiki) version 0.2.2 -> 1.0.0.
- `README.md` links to the repository of the package and uses `@v1` in the examples.
- Renamed the GitHub Actions workflows to the job-first naming convention: files `<ecosystem>--<job>.yml` -> `<job>--<ecosystem>.yml` (e.g. `ci--action.yml`) and workflow names `<Ecosystem> - <Job>` -> `<Job> - <Ecosystem>` (e.g. `CI - Action`), with the README status badges updated to match.
- The daily workflow runs [`runtime-and-dependency-bump-action`](https://github.com/hayat01sh1da/runtime-and-dependency-bump-action) instead of the shell scripts under `.github/scripts/`, which are removed.

## 3. Related Packages

- Source code of the package: [hayat01sh1da/spreen-wiki](https://github.com/hayat01sh1da/spreen-wiki)
- [spreen-wiki on PyPI](https://pypi.org/project/spreen-wiki/)
- [spreen-wiki on RubyGems](https://rubygems.org/gems/spreen-wiki)
- [spreen-wiki on npm](https://www.npmjs.com/package/spreen-wiki)

## 4. Full Changelog

https://github.com/hayat01sh1da/github-wiki-organiser-action/compare/v0.1.2...v1.0.0

