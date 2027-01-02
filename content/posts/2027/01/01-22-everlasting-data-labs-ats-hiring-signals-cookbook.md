---
title: "ATS Hiring Intent & Job Signals Monitor"
date: 2027-01-01 22:39:55 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/ats-hiring-signals-cookbook"
marketplace: "https://github.com/marketplace/actions/ats-hiring-intent-job-signals-monitor"
version: "v0.1.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action automates the tracking of hiring intent across multiple applicant tracking systems (ATS) using a zero-dependency Python CLI, SDK, SARIF 2.1.0 alerts, or scheduled GitHub Actions. Key capabilities include:\n\n- **Zero runtime dependencies** for offline evaluation.\n- Live multi-ATS scraping via the Apify Actor `everlasting_card/ats-hiring-intent-mcp`.\n- CI & Code Scanning native output formats (Markdown, JSON, CRM/Clay CSV, SARIF 2.1.0).\n- Scheduled workflows to track competitor career boards and post rich Markdown reports in GitHub Security -> Code Scanning."
---


Version updated for **https://github.com/everlasting-data-labs/ats-hiring-signals-cookbook** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ats-hiring-intent-job-signals-monitor) to find the latest changes.

## Action Summary

This GitHub Action automates the tracking of hiring intent across multiple applicant tracking systems (ATS) using a zero-dependency Python CLI, SDK, SARIF 2.1.0 alerts, or scheduled GitHub Actions. Key capabilities include:

- **Zero runtime dependencies** for offline evaluation.
- Live multi-ATS scraping via the Apify Actor `everlasting_card/ats-hiring-intent-mcp`.
- CI & Code Scanning native output formats (Markdown, JSON, CRM/Clay CSV, SARIF 2.1.0).
- Scheduled workflows to track competitor career boards and post rich Markdown reports in GitHub Security -> Code Scanning.

## What's Changed

## `ats-hiring-signals` v0.1.0

Track B2B hiring surges, leadership hires, tech-stack shifts, and remote/geography expansion across **Greenhouse, Lever, Ashby, SmartRecruiters, Workable, and Recruitee** from Python, the CLI, or GitHub Actions.

### Highlights
- **PyPI Package & Zero-Dependency CLI / SDK:** `pip install ats-hiring-signals` (`ats-hiring-signals` / `ats-signals`, Python 3.10+, pure stdlib).
- **Composite GitHub Action:** `everlasting-data-labs/ats-hiring-signals-cookbook@v0.1.0` for scheduled or CI/CD hiring-signal monitoring.
- **Offline Evaluation & Baseline Diffing:** Zero-auth `--demo` dataset, `--input` snapshot evaluation, and `--baseline` diffing to surface hiring surges, department deltas, and new geographies.
- **SARIF 2.1.0 & Native GitHub Summaries:** Emits valid SARIF 2.1.0 (`ATS001`–`ATS004`) for GitHub Code Scanning, automatic `$GITHUB_STEP_SUMMARY` Markdown tables, JSON/CSV exports, and `--fail-on-signals` CI gating.
- **Live Multi-ATS Scraping via Apify:** Connect live Greenhouse, Lever, Ashby, SmartRecruiters, Workable, and Recruitee boards via [`everlasting_card/ats-hiring-intent-mcp`](https://apify.com/everlasting_card/ats-hiring-intent-mcp) using Apify's free `$5/mo` Starter credit (no credit card required).

### Quick Start
```bash
pip install ats-hiring-signals
ats-hiring-signals --demo --sarif ats-signals.sarif
```

