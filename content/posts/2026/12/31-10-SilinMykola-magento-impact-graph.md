---
title: Magento impact graph
date: 2026-12-31 10:02:19 +00:00
tags:
  - SilinMykola
  - GitHub Actions
draft: false
repo: https://github.com/SilinMykola/magento-impact-graph
marketplace: https://github.com/marketplace/actions/magento-impact-graph
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action generates impact graphs for Magento 2 projects to show dependencies between modules, classes, and methods. It helps identify which tests to run and what effects changes have on the codebase before merging them. The tool is useful for both manual analysis and integration into CI/CD pipelines.
---


Version updated for **https://github.com/SilinMykola/magento-impact-graph** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/magento-impact-graph) to find the latest changes.

## Action Summary

This GitHub Action generates impact graphs for Magento 2 projects to show dependencies between modules, classes, and methods. It helps identify which tests to run and what effects changes have on the codebase before merging them. The tool is useful for both manual analysis and integration into CI/CD pipelines.

## What's Changed

**See what a pull request affects, right in the pull request.** The tool is now also a [GitHub Action](https://github.com/marketplace/actions/magento-impact-graph), and one command shows the same for any open pull request by its number.

![The graph of a change: changed methods on the left, their effects step by step to the right](https://raw.githubusercontent.com/SilinMykola/magento-impact-graph/v0.3.0/docs/change.png)

## A comment on every pull request

The action writes which controllers, cron jobs and API routes lead to the changed code and which tests to run, and links the interactive graph. A new commit updates the same comment.

```yaml
- uses: actions/checkout@v7
  with:
    fetch-depth: 2
- uses: SilinMykola/magento-impact-graph@v0.3.0
```

[See it on a real change in Magento Open Source](https://github.com/SilinMykola/magento2/pull/1) or [copy the whole workflow](https://github.com/SilinMykola/magento-impact-graph#in-every-pull-request-on-github). It needs a whole Magento project, the repository of a single module is not enough.

## Look at a pull request before you review it

```bash
vendor/bin/impact-graph pr 42110 --format=html --output=pr.html
```

You stay on your branch and your files are not touched: the pull request is read in a temporary copy that is deleted at the end. For Magento Open Source this takes about 20 seconds.

## See what the E2E tests really ran

With `--coverage` and a report of [MageLens](https://github.com/MageLens/MageLens) 1.10 or newer, the page can color the graph by E2E coverage: every line of a method, some lines, or none. Each box has the numbers, for example "8 tests, 5 of 6 lines".

## Also new

- A changed `.phtml` template is in the graph of `diff`, with the E2E tests that rendered it.
- An object that is called as a function, `$tool()`, leads to the `__invoke` of its class.
- `--format=markdown` gives a short list of what to check, for a comment or a chat.

## Update

```bash
composer require --dev silin/magento-impact-graph:^0.3
```

If you installed 0.2, `composer update` alone stays on 0.2.

- The part that does not depend on Magento is now a package of its own, [`silin/impact-graph-engine`](https://github.com/SilinMykola/impact-graph-engine). Composer installs it by itself.
- Only with `--coverage`: the report must contain `php/line-coverage.json`. MageLens writes it since 1.10.

Do you work with Shopware 6 too? The same tool is there as [shopware-impact-graph](https://github.com/SilinMykola/shopware-impact-graph).

**All changes:** https://github.com/SilinMykola/magento-impact-graph/compare/v0.2.0...v0.3.0

