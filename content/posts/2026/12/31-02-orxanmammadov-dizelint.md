---
title: DizeLint locale review
date: 2026-12-31 02:53:11 +00:00
tags:
  - orxanmammadov
  - GitHub Actions
draft: false
repo: https://github.com/orxanmammadov/dizelint
marketplace: https://github.com/marketplace/actions/dizelint-locale-review
version: v0.43.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, DizeLint, automates the process of finding broken translations in software projects by analyzing strings across various languages. It checks for errors like incorrect variable names, out-of-date text, and missing translations, and provides detailed reports on these issues in pull requests or as annotations. The action is particularly useful for developers to catch potential language-related bugs early in the development cycle.
---


Version updated for **https://github.com/orxanmammadov/dizelint** to version **v0.43.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dizelint-locale-review) to find the latest changes.

## Action Summary

This GitHub Action, DizeLint, automates the process of finding broken translations in software projects by analyzing strings across various languages. It checks for errors like incorrect variable names, out-of-date text, and missing translations, and provides detailed reports on these issues in pull requests or as annotations. The action is particularly useful for developers to catch potential language-related bugs early in the development cycle.

## What's Changed

## Rails projects

The tool was tried on eleven more open source projects, among them OpenProject, Open Food Network and Zammad.

- Translations in a folder beside the originals are found, as in `config/locales/crowdin/de.yml`. In OpenProject, 57 original files are checked instead of 4.
- A quoted text may go on in the column of its key. Ruby reads that, and the tool refused the whole file.
- `unused` knows the subjects of mailers, `t('.states.' + name)` in a view and `t(:title, scope: i18n_scope)`. It called these texts unused before.

## Speed

Common YAML files are read several times faster, with the same result. OpenProject takes 25 seconds instead of 85.

## Other changes

- The summary says how many files could not be read. Before, it could say "No broken translations" although the original file was not readable.
- `tw` beside Chinese is Taiwan, not Twi.
- `%C3%B6` in an address is no variable.
- `js-de.yml` beside `de.yml` is not reported as an unknown language.

