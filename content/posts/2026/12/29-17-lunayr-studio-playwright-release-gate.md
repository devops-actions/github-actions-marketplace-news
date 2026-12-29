---
title: Playwright Release Gate
date: 2026-12-29 17:24:51 +00:00
tags:
  - lunayr-studio
  - GitHub Actions
draft: false
repo: https://github.com/lunayr-studio/playwright-release-gate
marketplace: https://github.com/marketplace/actions/playwright-release-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `playwright-release-gate` GitHub Action automates automated testing and validation of web pages, including accessibility, layout issues, broken links, missing SEO metadata, and foundational accessibility regressions. It runs these checks across desktop and mobile viewports and outputs a summary to `$GITHUB_STEP_SUMMARY`. The action can be easily integrated into CI pipelines to ensure the quality of web applications before deployment.
---


Version updated for **https://github.com/lunayr-studio/playwright-release-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/playwright-release-gate) to find the latest changes.

## Action Summary

The `playwright-release-gate` GitHub Action automates automated testing and validation of web pages, including accessibility, layout issues, broken links, missing SEO metadata, and foundational accessibility regressions. It runs these checks across desktop and mobile viewports and outputs a summary to `$GITHUB_STEP_SUMMARY`. The action can be easily integrated into CI pipelines to ensure the quality of web applications before deployment.

## What's Changed

Initial public release of **Playwright Release Gate** (`lunayr-studio/playwright-release-gate@v1`).

    ### Included
    - Multi-viewport layout checks (`desktop` `1440x900`, `mobile` `390x844`) for horizontal overflow and header/nav overlaps
    - SEO & OpenGraph metadata checks (`<html lang>`, `<title>`, `description`, `canonical`, `og:title`, `og:description`)
    - Foundational accessibility checks (`img[alt]`, `<h1>`, visible interactive labels)
    - `HEAD`-first same-origin internal link verification (with `GET` fallback on `405`/`501`)
    - Native `$GITHUB_STEP_SUMMARY` Markdown table, `--json`, `--skip-links`, and `--skip-checks` options

    ### Usage
    ```yaml
    - uses: lunayr-studio/playwright-release-gate@v1
      with:
        url: https://your-staging-url.example.com
