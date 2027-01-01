---
title: fastry Deploy Marker & Post-Deploy Scan
date: 2027-01-01 18:47:45 +00:00
tags:
  - fastry-com
  - GitHub Actions
draft: false
repo: https://github.com/fastry-com/deploy-marker-action
marketplace: https://github.com/marketplace/actions/fastry-deploy-marker-post-deploy-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action automates the monitoring and post-deploy scanning of websites using fastry, a EU-hosted website monitoring tool. It records every release as a vertical deployment marker and triggers automatic browser scans with regression alerts, providing clear job summaries and outputs in GitHub Actions runs.
---


Version updated for **https://github.com/fastry-com/deploy-marker-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fastry-deploy-marker-post-deploy-scan) to find the latest changes.

## Action Summary

The GitHub Action automates the monitoring and post-deploy scanning of websites using fastry, a EU-hosted website monitoring tool. It records every release as a vertical deployment marker and triggers automatic browser scans with regression alerts, providing clear job summaries and outputs in GitHub Actions runs.

## What's Changed

Initial release of the official **fastry Deploy Marker & Post-Deploy Scan** GitHub Action (`node24`).

### Highlights
- Works with any GitHub Actions deployment workflow (Docker, Coolify, SSH, Hetzner, Fly.io, AWS, rsync, Cloudflare, etc.) — no repository webhook setup required.
- Automatically captures `commit`, `branch`, `author`, `commit_url`, and `message` from GitHub Actions metadata.
- Fail-open by default (`fail-on-error: false`) with automatic retry on `429` (`Retry-After`) and transient `5xx` errors.
- Outputs `deployment-id`, `deployment-url`, `monitor-ids`, `scans`, and `status`, plus a Markdown Job Summary with direct link to fastry.com and scheduled post-deploy Lighthouse scans.
- Free plan compatible (API access and 2 automatic post-deploy browser scans per day included).

Full guide: https://fastry.com/docs/deployments
