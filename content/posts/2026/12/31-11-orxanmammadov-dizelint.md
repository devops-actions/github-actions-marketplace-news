---
title: DizeLint locale review
date: 2026-12-31 11:06:41 +00:00
tags:
  - orxanmammadov
  - GitHub Actions
draft: false
repo: https://github.com/orxanmammadov/dizelint
marketplace: https://github.com/marketplace/actions/dizelint-locale-review
version: v0.44.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  DizeLint is a tool that checks for broken translations in projects by analyzing the languages of a project. It identifies mistakes like incorrect variable names, missing or incorrect number formats, and wrong text usage in different locales. The action can run on command line, GitHub pull requests, and browser interfaces to ensure translations are consistent across all languages. It also provides features to rename keys, list unused texts, and export texts for translators.
---


Version updated for **https://github.com/orxanmammadov/dizelint** to version **v0.44.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dizelint-locale-review) to find the latest changes.

## Action Summary

DizeLint is a tool that checks for broken translations in projects by analyzing the languages of a project. It identifies mistakes like incorrect variable names, missing or incorrect number formats, and wrong text usage in different locales. The action can run on command line, GitHub pull requests, and browser interfaces to ensure translations are consistent across all languages. It also provides features to rename keys, list unused texts, and export texts for translators.

## What's Changed

## Fixes

- A number or a switch that a translation lacks, such as `"firstDayOfWeek": 0`, stopped `dizelint`, `fill` and `export` with "source.includes is not a function".
- JSON, JavaScript and PHP files may name their language above the texts, as in `{ "tr": { … } }` beside `{ "en": { … } }`. The tool took that name for a key, so it compared nothing and said that every variable was in place. `fill`, `rename`, `--fix` and `--prune` keep this shape too.
- "One game" needs no number, also when the variable is called `{{number}}` or `{{formattedCount}}` instead of `{{count}}`.

Found while trying the tool on 35 more open source projects.

