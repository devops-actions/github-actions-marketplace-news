---
title: grafana-pr-preview
date: 2026-12-07 06:52:43 +00:00
tags:
  - unorig-username
  - GitHub Actions
draft: false
repo: https://github.com/unorig-username/grafana-pr-preview
marketplace: https://github.com/marketplace/actions/grafana-pr-preview
version: v0.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  This GitHub Action, grafana-pr-preview, automates the process of previewing Grafana dashboards and alert rules in pull requests. It helps reviewers spot issues more easily by displaying changes on real data. The action runs against real datasources and deletes previews when a pull request is merged or closed, or after a week of inactivity.
---


Version updated for **https://github.com/unorig-username/grafana-pr-preview** to version **v0.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/grafana-pr-preview) to find the latest changes.

## Action Summary

**Summary:**

This GitHub Action, grafana-pr-preview, automates the process of previewing Grafana dashboards and alert rules in pull requests. It helps reviewers spot issues more easily by displaying changes on real data. The action runs against real datasources and deletes previews when a pull request is merged or closed, or after a week of inactivity.

## What's Changed

First release.

- `deploy` copies the dashboards and alert rules a pull request changes
  into a Grafana folder for that pull request, renamed so nothing
  collides, and comments on the pull request with links.
- `destroy` removes the folder when the pull request is merged or closed.
- `reap` removes previews of closed, deleted or idle pull requests.
- Preview alert rules go only to a preview contact point, or are paused.
  Recording rules are always paused. Rules are also paused when Grafana
  sends alerts to an external Alertmanager.
- Reads dashboard JSON, dashboard exports, `dashboard.grafana.app` v0 and
  v1 resources, alert rule provisioning files and provisioning API JSON.
- GitHub Action that downloads a release binary, for Linux, macOS and
  Windows on amd64 and arm64.

