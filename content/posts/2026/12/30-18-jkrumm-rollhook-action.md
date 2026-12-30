---
title: RollHook Deploy
date: 2026-12-30 18:06:55 +00:00
tags:
  - jkrumm
  - GitHub Actions
draft: false
repo: https://github.com/jkrumm/rollhook-action
marketplace: https://github.com/marketplace/actions/rollhook-deploy
version: v1.11.0
dependentsNumber: "4"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the deployment process to a [RollHook](https://rollhook.com) server by building an image, pushing it, rolling it out, and streaming logs. It uses OIDC tokens for authentication without storing secrets in the repository. The action supports both building images locally or using existing tags, and it can purge Cloudflare cache after successful deployments.
---


Version updated for **https://github.com/jkrumm/rollhook-action** to version **v1.11.0**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rollhook-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates the deployment process to a [RollHook](https://rollhook.com) server by building an image, pushing it, rolling it out, and streaming logs. It uses OIDC tokens for authentication without storing secrets in the repository. The action supports both building images locally or using existing tags, and it can purge Cloudflare cache after successful deployments.

## What's Changed

# [1.11.0](https://github.com/jkrumm/rollhook-action/compare/v1.10.1...v1.11.0) (2026-12-30)


### Features

* **deploy:** send the deployed commit with the deploy ([b7807c4](https://github.com/jkrumm/rollhook-action/commit/b7807c40db28a3fc9b9edd99be7193a38eef9482))

