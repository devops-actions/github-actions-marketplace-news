---
title: "GitHub Wiki Organiser"
date: 2027-01-02 02:13:35 +00:00
tags:
  - "hayat01sh1da"
  - GitHub Actions
draft: false
repo: "https://github.com/hayat01sh1da/github-wiki-organiser-action"
marketplace: "https://github.com/marketplace/actions/github-wiki-organiser"
version: "v1.0.1"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "The GitHub Wiki Organiser action automates the organization of a GitHub wiki by grouping pages according to their Owner or Category and regenerating the `Home.md` and `_Sidebar.md` files. It uses the `spreen-wiki` PyPI package to perform this task, checks out the wiki, runs the `wiki-organise` CLI, commits and pushes changes if necessary, and optionally sends notifications via Slack. The action is triggered by a scheduled workflow or manually through the workflow_dispatch event."
---


Version updated for **https://github.com/hayat01sh1da/github-wiki-organiser-action** to version **v1.0.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-wiki-organiser) to find the latest changes.

## Action Summary

The GitHub Wiki Organiser action automates the organization of a GitHub wiki by grouping pages according to their Owner or Category and regenerating the `Home.md` and `_Sidebar.md` files. It uses the `spreen-wiki` PyPI package to perform this task, checks out the wiki, runs the `wiki-organise` CLI, commits and pushes changes if necessary, and optionally sends notifications via Slack. The action is triggered by a scheduled workflow or manually through the workflow_dispatch event.

## What's Changed

`uses: hayat01sh1da/github-wiki-organiser-action@v1` — powered by [`spreen-wiki`](https://github.com/hayat01sh1da/spreen-wiki) 2.0.0.

## 1. Changed

- Bumped the pinned [`spreen-wiki`](https://github.com/hayat01sh1da/spreen-wiki) version 1.0.0 -> 2.0.0. Only its library interface has breaking changes: the commands that this action runs, and the inputs and outputs, are the same.

## 2. Related Packages

- Source code of the package: [hayat01sh1da/spreen-wiki](https://github.com/hayat01sh1da/spreen-wiki)
- [spreen-wiki on PyPI](https://pypi.org/project/spreen-wiki/)
- [spreen-wiki on RubyGems](https://rubygems.org/gems/spreen-wiki)
- [spreen-wiki on npm](https://www.npmjs.com/package/spreen-wiki)

## 3. Full Changelog

https://github.com/hayat01sh1da/github-wiki-organiser-action/compare/v1.0.0...v1.0.1

