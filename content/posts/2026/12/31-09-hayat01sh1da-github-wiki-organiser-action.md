---
title: GitHub Wiki Organiser
date: 2026-12-31 09:37:12 +00:00
tags:
  - hayat01sh1da
  - GitHub Actions
draft: false
repo: https://github.com/hayat01sh1da/github-wiki-organiser-action
marketplace: https://github.com/marketplace/actions/github-wiki-organiser
version: v0.1.2
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the organisation of a GitHub wiki from scheduled workflows. It organizes pages into a hierarchical structure based on their Owner or Category, updating the `Home.md` and `_Sidebar.md` files accordingly. The action also generates reports for pages without an owner or category. It uses the `spreen-wiki` package to perform these tasks and optionally sends notifications via Slack.
---


Version updated for **https://github.com/hayat01sh1da/github-wiki-organiser-action** to version **v0.1.2**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/github-wiki-organiser) to find the latest changes.

## Action Summary

This GitHub Action automates the organisation of a GitHub wiki from scheduled workflows. It organizes pages into a hierarchical structure based on their Owner or Category, updating the `Home.md` and `_Sidebar.md` files accordingly. The action also generates reports for pages without an owner or category. It uses the `spreen-wiki` package to perform these tasks and optionally sends notifications via Slack.

## What's Changed

Maintenance release of the **GitHub Wiki Organiser** composite action: `uses: hayat01sh1da/github-wiki-organiser-action@v0.1.2` — powered by the [spreen-wiki](https://pypi.org/project/spreen-wiki/) PyPI package.

## 1. Changed

* Bumped the interpreter provisioned by `actions/setup-python` 3.14.6 → 3.14.7, which fixes the `tarfile` extraction-filter bypass and the quadratic parsing of `html.parser` and `xml.etree.ElementTree`.
* Bumped the pinned `spreen-wiki` version 0.2.1 → 0.2.2. The behaviour of the package is unchanged.
* `README.md` pins `@v0.1.2` in the usage examples.

## 2. Full Changelog

* https://github.com/hayat01sh1da/github-wiki-organiser-action/compare/v0.1.1...v0.1.2

