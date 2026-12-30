---
title: TestDino Reporter
date: 2026-12-30 17:36:18 +00:00
tags:
  - testdino-hq
  - GitHub Actions
draft: false
repo: https://github.com/testdino-hq/testdino-actions
marketplace: https://github.com/marketplace/actions/testdino-reporter
version: v2.0.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action is deprecated and no longer functional. It automates the upload of Playwright test results to TestDino, a reporting tool for web testing. The action has been replaced by the `@testdino/playwright` reporter, which streams results during test execution and supports sending finished reports via environment variables or secrets.
---


Version updated for **https://github.com/testdino-hq/testdino-actions** to version **v2.0.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/testdino-reporter) to find the latest changes.

## Action Summary

This GitHub Action is deprecated and no longer functional. It automates the upload of Playwright test results to TestDino, a reporting tool for web testing. The action has been replaced by the `@testdino/playwright` reporter, which streams results during test execution and supports sending finished reports via environment variables or secrets.

## What's Changed

## This action is deprecated

The report upload this action runs is retired. From v2.0.0, the action stops with an error that explains how to switch. It does not send results.

Version 1.0.0 can finish with a green step even though no results reach TestDino.

## Switch to the reporter

1. Install the reporter: `npm install --save-dev @testdino/playwright`
2. Add `['@testdino/playwright', { token: process.env.TESTDINO_TOKEN }]` to the `reporter` list in your Playwright config.
3. Pass `TESTDINO_TOKEN` in the `env` of the step that runs your tests.
4. Remove this action from your workflow.

Your `TESTDINO_TOKEN` secret stays the same. Results stream to TestDino while your tests run.

- [GitHub Actions guide](https://docs.testdino.com/guides/playwright-github-actions)
- [Send a finished report](https://docs.testdino.com/cli/testdino-playwright-nodejs#send-a-finished-report), if you need to send results after the run

