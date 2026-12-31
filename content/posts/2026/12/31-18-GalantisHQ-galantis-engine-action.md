---
title: Send email with Galantis Engine
date: 2026-12-31 18:54:59 +00:00
tags:
  - GalantisHQ
  - GitHub Actions
draft: false
repo: https://github.com/GalantisHQ/galantis-engine-action
marketplace: https://github.com/marketplace/actions/send-email-with-galantis-engine
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Galantis Engine for GitHub Actions is a tool that automates sending emails directly from GitHub Actions workflows using the [Galantis Engine](https://www.galantis.com/engine) service. It allows users to send notifications such as test failures or project updates without needing to manage external email servers. The action supports various email types, attachments, and categories, making it versatile for different use cases within a workflow.
---


Version updated for **https://github.com/GalantisHQ/galantis-engine-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/send-email-with-galantis-engine) to find the latest changes.

## Action Summary

The Galantis Engine for GitHub Actions is a tool that automates sending emails directly from GitHub Actions workflows using the [Galantis Engine](https://www.galantis.com/engine) service. It allows users to send notifications such as test failures or project updates without needing to manage external email servers. The action supports various email types, attachments, and categories, making it versatile for different use cases within a workflow.

## What's Changed

Email yourself or your team from a GitHub Actions workflow with [Galantis Engine](https://www.galantis.com/engine), for example when the tests fail.

```yaml
- name: Email us when the tests fail
  if: failure()
  uses: GalantisHQ/galantis-engine-action@v1
  with:
    key: ${{ secrets.GALANTIS_API_KEY }}
    from: CI <ci@news.yourshop.com>
    to: team@yourshop.com
    subject: Tests failed in ${{ github.repository }}
    text: See ${{ github.server_url }}/${{ github.repository }}/actions/runs/${{ github.run_id }}
```

It runs on Node 24 and installs nothing. Give it `text`, `html` or both, and files to send along. Its outputs are the `id` of the email and its `status`.

- [Guide for GitHub Actions](https://www.galantis.com/engine/guides/github-actions-send-email)
- [Documentation](https://www.galantis.com/engine/docs)
- [Get an API key](https://console.engine.galantis.com/sign-up)
