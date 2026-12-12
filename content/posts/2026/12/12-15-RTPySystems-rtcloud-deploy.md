---
title: RTCloud Deploy
date: 2026-12-12 15:08:37 +00:00
tags:
  - RTPySystems
  - GitHub Actions
draft: false
repo: https://github.com/RTPySystems/rtcloud-deploy
marketplace: https://github.com/marketplace/actions/rtcloud-deploy
version: v1.2.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the deployment of new versions of an application to RTCloud. It checks for API key and app ID, builds a zip file respecting `.gitignore` or `.rtcloudignore`, commits it via the API, and optionally restarts the application if variables have changed. The action provides outputs like app ID, online status, and dashboard URL.
---


Version updated for **https://github.com/RTPySystems/rtcloud-deploy** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rtcloud-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates the deployment of new versions of an application to RTCloud. It checks for API key and app ID, builds a zip file respecting `.gitignore` or `.rtcloudignore`, commits it via the API, and optionally restarts the application if variables have changed. The action provides outputs like app ID, online status, and dashboard URL.

## What's Changed

Atualização de segurança das dependências. Quem usa @v1 recebe sozinho.
