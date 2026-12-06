---
title: CronPulse Schedule Guard
date: 2026-12-06 22:37:41 +00:00
tags:
  - stackpulse-lab
  - GitHub Actions
draft: false
repo: https://github.com/stackpulse-lab/cronpulse
marketplace: https://github.com/marketplace/actions/cronpulse-schedule-guard
version: v0.6.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  CronPulse is a zero-dependency command line tool that explains cron expressions, previews the next run times, and detects schedules that will never fire. It helps operators find typos in their cron schedules before they execute them and provides automated checks for invalid schedules. The tool can also explain how fields were parsed and check crontab drift against expected jobs.
---


Version updated for **https://github.com/stackpulse-lab/cronpulse** to version **v0.6.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cronpulse-schedule-guard) to find the latest changes.

## Action Summary

CronPulse is a zero-dependency command line tool that explains cron expressions, previews the next run times, and detects schedules that will never fire. It helps operators find typos in their cron schedules before they execute them and provides automated checks for invalid schedules. The tool can also explain how fields were parsed and check crontab drift against expected jobs.

## What's Changed

## CronPulse v0.6.2

- New zero-dependency composite GitHub Action: **CronPulse Schedule Guard** (`action.yml`, ready for GitHub Actions Marketplace)
- Supports `mode: drift` (crontab), `mode: timer-drift` (systemd `*.timer`), and `mode: check` (single expression + IANA timezone)
- Auto-published to PyPI via OIDC: `pip install cronpulse-cli==0.6.2`
