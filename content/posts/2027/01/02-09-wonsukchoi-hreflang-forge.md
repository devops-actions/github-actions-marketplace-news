---
title: "hreflang-forge"
date: 2027-01-02 09:13:35 +00:00
tags:
  - "wonsukchoi"
  - GitHub Actions
draft: false
repo: "https://github.com/wonsukchoi/hreflang-forge"
marketplace: "https://github.com/marketplace/actions/hreflang-forge"
version: "v1.5.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The hreflang-forge GitHub Action scans Next.js projects to generate an Sitemap.xml with `hreflang` alternate links for every page, detecting routes and i18n locales. It automates the creation of multilingual sitemaps without requiring npm installation. The tool supports Pages Router and App Router configurations and handles locale routing based on either legacy or prefixed URLs."
---


Version updated for **https://github.com/wonsukchoi/hreflang-forge** to version **v1.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/hreflang-forge) to find the latest changes.

## Action Summary

The hreflang-forge GitHub Action scans Next.js projects to generate an Sitemap.xml with `hreflang` alternate links for every page, detecting routes and i18n locales. It automates the creation of multilingual sitemaps without requiring npm installation. The tool supports Pages Router and App Router configurations and handles locale routing based on either legacy or prefixed URLs.

## What's Changed

### Added
- App Router projects that name their locale folder `[lang]`, `[language]` or `[lng]` now work the same as `[locale]`. Before, every route under such a folder was skipped as an unresolved dynamic route, and the sitemap came out empty. Applies only when locales are detected.
