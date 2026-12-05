---
title: LocaleGuard i18n Check
date: 2026-12-05 14:33:01 +00:00
tags:
  - Raiden-171
  - GitHub Actions
draft: false
repo: https://github.com/Raiden-171/localeguard-action
marketplace: https://github.com/marketplace/actions/localeguard-i18n-check
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `localeguard-action` automates i18n checks for translation files in CI, identifying missing keys, placeholder mismatches, ICU syntax issues, parse errors, extra or empty values, whitespace differences, and untranslated text. It fails the build on errors and provides warnings for other issues. The action supports various file formats and locales, checking every translation against a base locale.
---


Version updated for **https://github.com/Raiden-171/localeguard-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/localeguard-i18n-check) to find the latest changes.

## Action Summary

The GitHub Action `localeguard-action` automates i18n checks for translation files in CI, identifying missing keys, placeholder mismatches, ICU syntax issues, parse errors, extra or empty values, whitespace differences, and untranslated text. It fails the build on errors and provides warnings for other issues. The action supports various file formats and locales, checking every translation against a base locale.

## What's Changed

First release of **LocaleGuard i18n Check**.

- Checks JSON (flat and nested), ARB, gettext .po, Android `strings.xml`, iOS `.strings` and Rails-style YAML
- Finds missing and extra keys, placeholder mismatches (`{name}`, `{{name}}`, `%s`, `%1$s`, ICU arguments), empty or untranslated values, whitespace differences and broken ICU syntax
- GitHub annotations on the offending files plus a Markdown job summary
- `fail-on: error | warning | never`
- No network access, no dependencies

Usage:
```yaml
- uses: actions/checkout@v4
- uses: Raiden-171/localeguard-action@v1
  with:
    path: src/locales
```

Want the same checks inline while you edit, with quick-fixes? Try LocaleGuard for VS Code-compatible editors: https://open-vsx.org/extension/raiden-171/localeguard
