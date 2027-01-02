---
title: "Searcharis SEO Contract Gate"
date: 2027-01-02 10:16:21 +00:00
tags:
  - "AKzar1el"
  - GitHub Actions
draft: false
repo: "https://github.com/AKzar1el/searcharis-seo-contract-action"
marketplace: "https://github.com/marketplace/actions/searcharis-seo-contract-gate"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks static site builds against manually reviewed SEO contracts or a baseline. It detects unintended SEO changes and blocks only new regressions, using Bash and Python 3.11+. The action is runner-based with no API keys or dependencies. It supports optional checks like comparing independent HTML artifacts, enforcing full coverage, checking hreflang reciprocity, and verifying internal link policies."
---


Version updated for **https://github.com/AKzar1el/searcharis-seo-contract-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/searcharis-seo-contract-gate) to find the latest changes.

## Action Summary

This GitHub Action checks static site builds against manually reviewed SEO contracts or a baseline. It detects unintended SEO changes and blocks only new regressions, using Bash and Python 3.11+. The action is runner-based with no API keys or dependencies. It supports optional checks like comparing independent HTML artifacts, enforcing full coverage, checking hreflang reciprocity, and verifying internal link policies.

## What's Changed

First standalone release of the MIT-licensed Searcharis offline action.

- Validate reviewed SEO contracts against already-built HTML.
- Compare a separately trusted baseline and block only new regressions.
- Optional metadata, canonical, hreflang, internal-link and coverage checks; opt-in JSON, JUnit, Markdown and SARIF reports.
- No API keys, remote crawler or hosted Searcharis service. Python safe-path mode prevents a consumer checkout from shadowing the bundled checker.

Verified: 434 tests passed in a fresh checkout; upstream runtime provenance recorded in UPSTREAM.md. See README for the trust boundary and usage. Linux runners with Bash and Python 3.11+.
