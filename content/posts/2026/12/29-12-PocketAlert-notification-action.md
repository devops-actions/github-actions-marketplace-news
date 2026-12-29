---
title: Pocket Alert Push Notification
date: 2026-12-29 12:14:05 +00:00
tags:
  - PocketAlert
  - GitHub Actions
draft: false
repo: https://github.com/PocketAlert/notification-action
marketplace: https://github.com/marketplace/actions/pocket-alert-push-notification
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action sends push notifications to users' devices, automating the process of getting informed about build failures and approving deployments directly from their phone. It provides features like one-step alerting, asking questions during job waits, customizable action buttons, different alert levels, scheduled delivery, image attachments, and no dependencies on external services.
---


Version updated for **https://github.com/PocketAlert/notification-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pocket-alert-push-notification) to find the latest changes.

## Action Summary

This GitHub Action sends push notifications to users' devices, automating the process of getting informed about build failures and approving deployments directly from their phone. It provides features like one-step alerting, asking questions during job waits, customizable action buttons, different alert levels, scheduled delivery, image attachments, and no dependencies on external services.

## What's Changed


Workflows written for 1.0.0 keep working without changes.

### Added

- Approvals: `question` sends a push with Approve and Deny buttons and holds the job until it is answered.
  Own answers with `options` and `continue_on`, text replies with `allow_text`, a fallback with
  `default_answer`, and `timeout` from 30 seconds to 24 hours.
- Alert levels with `level`, from `silent` to `critical`.
- Up to three buttons with `actions`: open a URL, call a webhook, copy text.
- Scheduled delivery with `send_at` or `delay`.
- Images from the workspace or by URL with `image`.
- `fail_on_error: false` turns a failed notification into a warning.
- Outputs `message_id`, `scheduled`, `deliver_at`, `status`, `answer` and `answer_text`.
- The `v1` tag, which follows the latest 1.x release.

### Changed

- The action runs on Node.js 24. Self-hosted runners need version 2.327.1 or newer.
- The message text is no longer printed to the job log.
- Short rate limits (a minute or less) are retried.

### Security

- Redirects are no longer followed, so the API key cannot reach another host.
- Texts printed to the job log can no longer carry workflow commands.


