---
title: "AI Crawler & llms.txt Readiness Check"
date: 2027-01-02 01:23:05 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/ai-crawler-check"
marketplace: "https://github.com/marketplace/actions/ai-crawler-llms-txt-readiness-check"
version: "v0.1.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The `ai-crawler-check` GitHub Action automates the auditing of AI crawler access to websites, validates `/llms.txt` against the llmstxt.org specification, estimates HTML-to-Markdown token bloat, and emits SARIF 2.1.0 reports in CI or against live origins. It supports offline build gate and live site monitoring, with options for customizable score thresholds and SARIF file uploads."
---


Version updated for **https://github.com/everlasting-data-labs/ai-crawler-check** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-crawler-llms-txt-readiness-check) to find the latest changes.

## Action Summary

The `ai-crawler-check` GitHub Action automates the auditing of AI crawler access to websites, validates `/llms.txt` against the llmstxt.org specification, estimates HTML-to-Markdown token bloat, and emits SARIF 2.1.0 reports in CI or against live origins. It supports offline build gate and live site monitoring, with options for customizable score thresholds and SARIF file uploads.

## What's Changed

## What's New in v0.1.1

- **GitHub Action (`action.yml`)**: Composite GitHub Action (`everlasting-data-labs/ai-crawler-check@v0.1.1`) to audit `robots.txt` AI crawler policies (`GPTBot`, `ClaudeBot`, `PerplexityBot`, `OAI-SearchBot`, etc.), validate `/llms.txt` (`llmstxt.org`), and measure HTML-to-Markdown token bloat in CI (live URL or offline build artifacts).
- **SARIF 2.1.0 & Code Scanning**: Emit GitHub Code Scanning compliant SARIF (`--sarif-out` / `upload-sarif: true`) alongside JSON (`--json-out`) and Markdown `$GITHUB_STEP_SUMMARY` reports (`--summary-out`).
- **PyPI Package (`ai-crawler-audit`)**: Install standalone zero-dependency CLI via `pip install ai-crawler-audit` (provides the `ai-crawler-check` command).
- **Browser Auditor & Guides**: Audit live domains at https://tools.cuhuuhoang.com/ai-crawler-readiness · Generate `/llms.txt` at https://tools.cuhuuhoang.com/llms-txt-generator

