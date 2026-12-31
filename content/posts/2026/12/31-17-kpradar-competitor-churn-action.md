---
title: KPRadar Competitor Churn Monitor
date: 2026-12-31 17:37:02 +00:00
tags:
  - kpradar
  - GitHub Actions
draft: false
repo: https://github.com/kpradar/competitor-churn-action
marketplace: https://github.com/marketplace/actions/kpradar-competitor-churn-monitor
version: v1
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The KPRadar Competitor Churn Monitor GitHub Action automates the detection of L2-verified B2B buyers actively switching away from competitors on Reddit, Hacker News, Bluesky, and GitHub. It uses zero scraping maintenance by leveraging machine learning models to analyze user behavior patterns and detect churn. The action is configured with a schedule or workflow dispatch trigger, providing real-time insights into competitor activities.
---


Version updated for **https://github.com/kpradar/competitor-churn-action** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kpradar-competitor-churn-monitor) to find the latest changes.

## Action Summary

The KPRadar Competitor Churn Monitor GitHub Action automates the detection of L2-verified B2B buyers actively switching away from competitors on Reddit, Hacker News, Bluesky, and GitHub. It uses zero scraping maintenance by leveraging machine learning models to analyze user behavior patterns and detect churn. The action is configured with a schedule or workflow dispatch trigger, providing real-time insights into competitor activities.

## What's Changed

Initial public release of KPRadar Competitor Churn Monitor.

- Polls L2-verified B2B buyer-intent & competitor switching threads across Reddit, Hacker News, Bluesky, and GitHub via KPRadar Streamable HTTP MCP.
- Works out of the box in sandbox mode (no API key required) or with a personal Bearer key from https://kpradar.com/app#mcp.
- Optional native Slack webhook notifications.

