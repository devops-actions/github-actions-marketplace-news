---
title: RollHook Deploy
date: 2026-12-31 02:59:57 +00:00
tags:
  - jkrumm
  - GitHub Actions
draft: false
repo: https://github.com/jkrumm/rollhook-action
marketplace: https://github.com/marketplace/actions/rollhook-deploy
version: v1.12.2
dependentsNumber: "4"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the deployment of Docker images to RollHook, a serverless container hosting platform. It builds and pushes an image from your repository, triggers a rolling deploy, and streams logs to the job. The action handles OIDC tokens securely and automatically manages authentication credentials, ensuring that deployments are secure without requiring any secrets in your GitHub settings. The service can be configured with health checks and labels in its Docker Compose file to restrict who may deploy. Additionally, it supports cloudflare cache purging if needed, allowing for faster page load times after deployment.
---


Version updated for **https://github.com/jkrumm/rollhook-action** to version **v1.12.2**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rollhook-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates the deployment of Docker images to RollHook, a serverless container hosting platform. It builds and pushes an image from your repository, triggers a rolling deploy, and streams logs to the job. The action handles OIDC tokens securely and automatically manages authentication credentials, ensuring that deployments are secure without requiring any secrets in your GitHub settings. The service can be configured with health checks and labels in its Docker Compose file to restrict who may deploy. Additionally, it supports cloudflare cache purging if needed, allowing for faster page load times after deployment.

## What's Changed

## [1.12.2](https://github.com/jkrumm/rollhook-action/compare/v1.12.1...v1.12.2) (2026-12-30)


### Bug Fixes

* send a deploy again when it meets a RollHook restart ([2dae593](https://github.com/jkrumm/rollhook-action/commit/2dae59348cca9aa44df202de6965792355d5b7a9))

