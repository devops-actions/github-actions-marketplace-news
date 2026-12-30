---
title: DizeLint locale review
date: 2026-12-30 09:38:14 +00:00
tags:
  - orxanmammadov
  - GitHub Actions
draft: false
repo: https://github.com/orxanmammadov/dizelint
marketplace: https://github.com/marketplace/actions/dizelint-locale-review
version: v0.39.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  DizeLint is a linter for translation files that checks various issues such as broken variables, outdated texts, missing plural forms, and untranslated keys. It automates the process of identifying and fixing issues in translation projects across different platforms, including GitHub Actions and other CI/CD environments. The action helps ensure consistency and accuracy in translations by providing detailed reports and suggestions for improvements.
---


Version updated for **https://github.com/orxanmammadov/dizelint** to version **v0.39.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dizelint-locale-review) to find the latest changes.

## Action Summary

DizeLint is a linter for translation files that checks various issues such as broken variables, outdated texts, missing plural forms, and untranslated keys. It automates the process of identifying and fixing issues in translation projects across different platforms, including GitHub Actions and other CI/CD environments. The action helps ensure consistency and accuracy in translations by providing detailed reports and suggestions for improvements.

## What's Changed

## `rename` follows `useTranslations` of next-intl

With next-intl, `useTranslations("cart")` tells that `t("title")` means the text `cart.title`. `npx dizelint rename cart.title shop.heading` now changes these calls too:

```diff
 const t = useTranslations("cart");
+const tShop = useTranslations("shop");
-t("title");
+tShop("heading");
```

- `getTranslations`, `t.rich`, `t.markup`, `t.raw` and `t.has` work too.
- If nothing else uses `t`, its group changes and no second function is added.
- A component that gets `t` from others, as in `<Head t={t} />` or `columns(t)`, changes too if all of them give it the same group. Otherwise its calls are listed.
- For `t(item.label)`, the names in quotes are listed, also in files beside it in the imports.
- Folders such as `en/settings/list.json` count as groups: `settings.list.title`.

## Fixed

- `t("cart.title")` below `useTranslations("shop")` means `shop.cart.title`. `rename cart.title …` changed this call by mistake, and it stays now.
- After a change in `.po` files, the command reminds you to compile the `.mo` files again.

[Documentation](https://github.com/orxanmammadov/dizelint/blob/main/docs/command-line.md#rename-a-key)

