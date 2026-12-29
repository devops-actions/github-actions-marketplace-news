---
title: unbotch
date: 2026-12-29 11:28:01 +00:00
tags:
  - pritam-ago
  - GitHub Actions
draft: false
repo: https://github.com/pritam-ago/unbotch-action
marketplace: https://github.com/marketplace/actions/unbotch
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action runs the unbotch tool to help identify issues during builds and tests. It automatically adds annotations to pull requests when steps fail with common setup errors or configuration issues, improving build reliability and transparency for developers.
---


Version updated for **https://github.com/pritam-ago/unbotch-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/unbotch) to find the latest changes.

## Action Summary

This GitHub Action runs the unbotch tool to help identify issues during builds and tests. It automatically adds annotations to pull requests when steps fail with common setup errors or configuration issues, improving build reliability and transparency for developers.

## What's Changed

First release of the unbotch action.

Wrap any CI step with it. If the step fails, unbotch writes why in the job summary and marks the line that broke, with no token and no network calls beyond downloading unbotch. It explains setup failures (stale lock files, missing env vars, a database that isn't running, wrong runtime versions), not failing tests or lint.

```yaml
- uses: pritam-ago/unbotch-action@v1
  with:
    run: npm ci && npm run build
```

Uses unbotch 0.7.0. Part of [unbotch](https://github.com/pritam-ago/unbotch).
