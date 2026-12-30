---
title: Graphwake OpenAPI Breaking Change Alerts
date: 2026-12-30 10:26:59 +00:00
tags:
  - graphwake
  - GitHub Actions
draft: false
repo: https://github.com/graphwake/openapi-breaking-change-alerts
marketplace: https://github.com/marketplace/actions/graphwake-openapi-breaking-change-alerts
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action monitors OpenAPI specifications and alerts teams about breaking changes. It compares the spec with the live spec to score the impact and sends alerts to consumers of affected endpoints. The action supports various platforms like Slack, Microsoft Teams, and email for notifications. It also integrates with GitHub code scanning to provide detailed findings in SARIF format.
---


Version updated for **https://github.com/graphwake/openapi-breaking-change-alerts** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/graphwake-openapi-breaking-change-alerts) to find the latest changes.

## Action Summary

This GitHub Action monitors OpenAPI specifications and alerts teams about breaking changes. It compares the spec with the live spec to score the impact and sends alerts to consumers of affected endpoints. The action supports various platforms like Slack, Microsoft Teams, and email for notifications. It also integrates with GitHub code scanning to provide detailed findings in SARIF format.

## What's Changed

Check every pull request for breaking OpenAPI changes and alert only the teams that call the changed endpoints.

- Compares the pull request's OpenAPI 3.x or Swagger 2.0 spec with the live one
- Comments on the pull request with the breaking changes, the affected teams and an impact score from 0 to 100
- Alerts the affected teams in Slack, Microsoft Teams or email
- Optional: fail the build on breaking changes with `fail-on`, or write spec findings to a SARIF file with `sarif`
- Runs on Linux, macOS and Windows, x64 and arm64

```yaml
- uses: graphwake/openapi-breaking-change-alerts@v1
  with:
    spec: openapi.json
    key: ${{ secrets.GRAPHWAKE_KEY }}
```

It reads your spec, not your code. You need a Graphwake workspace: 14-day free trial, then a free plan (25 endpoints, 3 users). No credit card needed. https://graphwake.com

