---
title: Shipbadge scan
date: 2026-12-12 22:54:11 +00:00
tags:
  - shipbadge
  - GitHub Actions
draft: false
repo: https://github.com/shipbadge/shipbadge
marketplace: https://github.com/marketplace/actions/shipbadge-scan
version: v1.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Shipbadge GitHub Action scans AI-built apps for potential vulnerabilities and risks, providing a 0 to 100 exposure score along with remediation suggestions. It checks for secrets, exposed files, security headers, CORS settings, health endpoints, backend integrations, TLS configurations, certificate validity, and AI-readiness scores, helping developers identify and mitigate security issues before deployment.
---


Version updated for **https://github.com/shipbadge/shipbadge** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shipbadge-scan) to find the latest changes.

## Action Summary

The Shipbadge GitHub Action scans AI-built apps for potential vulnerabilities and risks, providing a 0 to 100 exposure score along with remediation suggestions. It checks for secrets, exposed files, security headers, CORS settings, health endpoints, backend integrations, TLS configurations, certificate validity, and AI-readiness scores, helping developers identify and mitigate security issues before deployment.

## What's Changed

First release of the Shipbadge GitHub Action: a free passive exposure scan of a public site in CI.

```yaml
- uses: shipbadge/shipbadge@v1
  with:
    url: https://staging.your-app.example
    fail-on: high
```

**Inputs:** `url` (required), `fail-on` (critical, high, medium, low or none; default `high`), `allow-stale` (default `false`), `api` (default `https://shipbadge.com`).
**Outputs:** `score` (security score 0-100), `ai-score` (AI-ready score 0-100).

Runs on the runner's own Node (18 or newer) with no dependencies. If the free per-IP scan limit is reached, the step warns and keeps the job green instead of failing. Only scan sites you own or may test; see https://shipbadge.com/methodology.

The CLI is on npm as [`shipbadge`](https://www.npmjs.com/package/shipbadge).

