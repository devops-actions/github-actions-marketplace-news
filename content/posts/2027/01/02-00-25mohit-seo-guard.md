---
title: "SEONova Guard - SEO Regression Check"
date: 2027-01-02 00:03:29 +00:00
tags:
  - "25mohit"
  - GitHub Actions
draft: false
repo: "https://github.com/25mohit/seo-guard"
marketplace: "https://github.com/marketplace/actions/seonova-guard-seo-regression-check"
version: "action-v1.0.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "SEONova Guard is a command-line tool that automates SEO regression testing by comparing HTML and HTTP signals from known-good routes against a candidate release. It reports observable changes such as new noindex tags, canonical URL changes, and changes to metadata and Open Graph title. The tool helps catch SEO regressions before deploying updates and complements existing deployment or test pipelines."
---


Version updated for **https://github.com/25mohit/seo-guard** to version **action-v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/seonova-guard-seo-regression-check) to find the latest changes.

## Action Summary

SEONova Guard is a command-line tool that automates SEO regression testing by comparing HTML and HTTP signals from known-good routes against a candidate release. It reports observable changes such as new noindex tags, canonical URL changes, and changes to metadata and Open Graph title. The tool helps catch SEO regressions before deploying updates and complements existing deployment or test pipelines.

## What's Changed

Initial Marketplace release of the SEONova Guard composite GitHub Action.

Check a deployed preview against a reviewed SEO baseline and fail CI on blocking regressions such as unexpected noindex, canonical or sitemap changes. Runs in your own CI environment; no API key required. Use only on sites you are authorized to check. Requires Node.js 22.12+ and Bash, explicit route configuration and known-good baseline. Tested with Node.js 22 and 24, including clean and broken-preview smoke tests.

Usage: `uses: 25mohit/seo-guard@action-v1.0.0` with the required `origin` input. Pin the reviewed commit SHA for reproducibility; see README for setup and limitations.

This is an Action-only release; npm remains @seonova/seo-guard v0.1.1.
