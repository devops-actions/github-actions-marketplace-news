---
title: Actions Status Discord (and Slack)
date: 2026-12-13 06:51:26 +00:00
tags:
  - sarisia
  - GitHub Actions
draft: false
repo: https://github.com/sarisia/actions-status-discord
marketplace: https://github.com/marketplace/actions/actions-status-discord-and-slack
version: v1.17.0
dependentsNumber: "3,987"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the posting of GitHub Actions status to both Discord and Slack. It is designed to be simple yet flexible, supporting various configurations such as custom content, titles, descriptions, images, and colors. The action supports both webhook endpoints and can send messages directly to users or bots in Slack and Discord.
---


Version updated for **https://github.com/sarisia/actions-status-discord** to version **v1.17.0**.

- This action is used across all versions by **3,987** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/actions-status-discord-and-slack) to find the latest changes.

## Action Summary

This GitHub Action automates the posting of GitHub Actions status to both Discord and Slack. It is designed to be simple yet flexible, supporting various configurations such as custom content, titles, descriptions, images, and colors. The action supports both webhook endpoints and can send messages directly to users or bots in Slack and Discord.

## What's Changed

## What's Changed

- **Slack Support!** Same action, works for both Discord and Slack!
  
  | Discord | Slack |
  | - | - |
  | <img width="335" height="224" alt="image" src="https://github.com/user-attachments/assets/c0aa6da3-093d-4341-9577-47349e6fbc4f" /> | <img width="398" height="225" alt="image" src="https://github.com/user-attachments/assets/8b504995-a2dd-4006-a29c-954061ab09f5" /> |

  ```yaml
  - uses: sarisia/actions-status-discord@v1
    if: always() # make sure failure is reported
    id: status # give this step an ID to reference its outputs later
    with:
      ack_no_webhook: true # suppress "no webhook given" warning

  - uses: slackapi/slack-github-action@v4
    if: always()
    with:
      webhook: ${{ secrets.SLACK_WEBHOOK_URL }}
      webhook-type: incoming-webhook
      payload: ${{ steps.status.outputs.slack_payload }}
  ```

  See [README](https://github.com/sarisia/actions-status-discord) for details


**Full Changelog**: https://github.com/sarisia/actions-status-discord/compare/v1.16.2-src...v1.17.0-src
