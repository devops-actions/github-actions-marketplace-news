---
title: OxyPages Deploy
date: 2026-12-29 10:55:01 +00:00
tags:
  - oxypages
  - GitHub Actions
draft: false
repo: https://github.com/oxypages/deploy-action
marketplace: https://github.com/marketplace/actions/oxypages-deploy
version: v1.0.3
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The OxyPages Deploy GitHub Action automates the deployment of static sites or built folders to [OxyPages](https://oxypages.com). It zips your output directory and makes a single API call, requiring an API key stored as a repository secret. The action supports optional build steps using `build-command` and `install-command`. It provides default excludes for common directories and files, outputs deployment details, and writes job summaries with the live link.
---


Version updated for **https://github.com/oxypages/deploy-action** to version **v1.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oxypages-deploy) to find the latest changes.

## Action Summary

The OxyPages Deploy GitHub Action automates the deployment of static sites or built folders to [OxyPages](https://oxypages.com). It zips your output directory and makes a single API call, requiring an API key stored as a repository secret. The action supports optional build steps using `build-command` and `install-command`. It provides default excludes for common directories and files, outputs deployment details, and writes job summaries with the live link.

## What's Changed

The API key is no longer visible to the install and build commands, and `api-url` must be an https address. Tip: limit the key to the one project you deploy.
