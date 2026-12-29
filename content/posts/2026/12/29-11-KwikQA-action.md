---
title: KwikQA
date: 2026-12-29 11:24:19 +00:00
tags:
  - KwikQA
  - GitHub Actions
draft: false
repo: https://github.com/KwikQA/action
marketplace: https://github.com/marketplace/actions/kwikqa
version: v1.3.9
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  KwikQA is a GitHub Action that helps diagnose and provide detailed reports on test failures. It automates the process of running KwikQA, which analyzes failed tests to identify shared causes and evidence. The action supports various testing frameworks like Playwright, Cypress, WebdriverIO, Java, pytest, and Cucumber-JVM. Key capabilities include summarizing failures in comments, generating diagnostic reports with shared cause analysis, and sending results to Slack or Microsoft Teams through webhooks.
---


Version updated for **https://github.com/KwikQA/action** to version **v1.3.9**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kwikqa) to find the latest changes.

## Action Summary

KwikQA is a GitHub Action that helps diagnose and provide detailed reports on test failures. It automates the process of running KwikQA, which analyzes failed tests to identify shared causes and evidence. The action supports various testing frameworks like Playwright, Cypress, WebdriverIO, Java, pytest, and Cucumber-JVM. Key capabilities include summarizing failures in comments, generating diagnostic reports with shared cause analysis, and sending results to Slack or Microsoft Teams through webhooks.

## What's Changed

KwikQA Action now runs CLI 0.18.3 by default. Workflows using KwikQA/action@v1 pick up this change automatically. An explicit version input still takes precedence.
