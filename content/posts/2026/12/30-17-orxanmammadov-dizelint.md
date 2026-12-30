---
title: DizeLint locale review
date: 2026-12-30 17:33:01 +00:00
tags:
  - orxanmammadov
  - GitHub Actions
draft: false
repo: https://github.com/orxanmammadov/dizelint
marketplace: https://github.com/marketplace/actions/dizelint-locale-review
version: v0.41.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  DizeLint is a linter tool designed to check and improve translation files in web, mobile, and server projects. It detects broken variables, outdated texts, missing plural forms, and other issues in translation files. The action automates these checks on the command line, GitHub Actions, and the browser.
---


Version updated for **https://github.com/orxanmammadov/dizelint** to version **v0.41.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dizelint-locale-review) to find the latest changes.

## Action Summary

DizeLint is a linter tool designed to check and improve translation files in web, mobile, and server projects. It detects broken variables, outdated texts, missing plural forms, and other issues in translation files. The action automates these checks on the command line, GitHub Actions, and the browser.

## What's Changed

## Fewer false findings

The tool was tried as a first-time user on twelve open source projects. These findings are gone:

- `{{value, number}}` of i18next was read as a broken ICU message. In gethomepage/homepage this made 133 findings instead of 8.
- `{{percent}}%-ot`, a Hungarian suffix, and `${ and }` in an explanation are no variables.
- `{{Country}}` in Android texts is plain text.
- "1:1" may become "100%", and Japanese "16進法" is hexadecimal.
- `hardcoded` took conditions of Angular, `@if (can({ … }))`, for texts.

## Flutter projects with slang

Settings in keys, as in `days(plural, param=n)`, notes and the lists of missing translations are understood. `unused` finds these keys in the code.

## New finding

A translated link to another text, such as `@: செனரல்` for `@:general.off` in slang and vue-i18n, is an error. `--fix` corrects it.

## Setup

- `init` writes `dizelint.yml` if another workflow is called `translations.yml`. Before, it left the check out.
- `dizelint --fix` ends with the short summary, not with a line for every missing text.
- `cn/app.json` is Chinese, and a folder `src` is not Sardinian.
- `unused` tells that it has nothing to do for gettext and Angular files.

