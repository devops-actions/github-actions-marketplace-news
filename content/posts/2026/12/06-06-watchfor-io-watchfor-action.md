---
title: WatchFor Monitoring
date: 2026-12-06 06:24:04 +00:00
tags:
  - watchfor-io
  - GitHub Actions
draft: false
repo: https://github.com/watchfor-io/watchfor-action
marketplace: https://github.com/marketplace/actions/watchfor-monitoring
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates deployment-time tasks for [WatchFor](https://watchfor.io) uptime and infrastructure monitoring. It allows users to mute alerts during deployments, check monitors after deployment, manage monitor creation and deletion, and ping heartbeat monitors. The action runs on Linux and macOS runners and supports configuring checks, muting, and ending maintenance windows.
---


Version updated for **https://github.com/watchfor-io/watchfor-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/watchfor-monitoring) to find the latest changes.

## Action Summary

This GitHub Action automates deployment-time tasks for [WatchFor](https://watchfor.io) uptime and infrastructure monitoring. It allows users to mute alerts during deployments, check monitors after deployment, manage monitor creation and deletion, and ping heartbeat monitors. The action runs on Linux and macOS runners and supports configuring checks, muting, and ending maintenance windows.

## What's Changed

Heartbeats from scheduled jobs, and maintenance windows that end when the deploy does.

- `heartbeat` pings a heartbeat monitor from a scheduled job, so a nightly build that fails or never runs raises an incident. It needs only the monitor's `ping-url` (no API key) and `status`: `success`, `fail`, `start`, an exit code, or `job.status` as it is (`cancelled` sends nothing). A start and its finish pair up by `run-id`, so WatchFor records the run's duration.
- `maintenance` and `maintenance-end` now end the window when the job ends instead of switching it off. Before, alerts came back within a minute, but the time up to the planned end still counted as maintenance, so an outage right after a short deploy was left out of uptime and SLA. Now alerts resume at once, the uptime exclusion stops when the job ends, and the window stays on the Maintenance page.
- `api-key` is no longer required by `action.yml`; every command except `heartbeat` still needs it and says so when it is missing.
- CI runs the action on `macos-latest` as well as `ubuntu-latest`.

Docs: https://watchfor.io/docs/api/github-actions
