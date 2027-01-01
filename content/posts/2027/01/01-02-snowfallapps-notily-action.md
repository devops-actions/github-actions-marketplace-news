---
title: Notily – Push Notifications
date: 2027-01-01 02:08:31 +00:00
tags:
  - snowfallapps
  - GitHub Actions
draft: false
repo: https://github.com/snowfallapps/notily-action
marketplace: https://github.com/marketplace/actions/notily-push-notifications
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Actions workflow automates sending build, deployment, and automation notifications to various endpoints (devices, email, webhooks, and topics) using the Notily service. It allows you to specify recipients by endpoint ID, name, or topic, with the option to include an idempotency key for reliable message delivery. The Action supports setting a title and optional content for notifications and includes detailed outputs on success or failure.
---


Version updated for **https://github.com/snowfallapps/notily-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/notily-push-notifications) to find the latest changes.

## Action Summary

This GitHub Actions workflow automates sending build, deployment, and automation notifications to various endpoints (devices, email, webhooks, and topics) using the Notily service. It allows you to specify recipients by endpoint ID, name, or topic, with the option to include an idempotency key for reliable message delivery. The Action supports setting a title and optional content for notifications and includes detailed outputs on success or failure.

## What's Changed

First stable release of the Notily GitHub Action.

- Send workflow notifications to Endpoints and Topics with your Notily API token.
- Supports multiple targets, title/content and optional idempotency key.
- Reports per-recipient handoff counts and message ID. Partial or complete failed sends fail the step without automatic retry.
- Node.js 24, no runtime dependencies, fixed HTTPS API URL.

Use `snowfallapps/notily-action@v1` or pin `@v1.0.0`.

[Documentation](https://github.com/snowfallapps/notily-action#quick-start)

