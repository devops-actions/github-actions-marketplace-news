---
title: RollHook Deploy
date: 2027-01-01 17:35:33 +00:00
tags:
  - jkrumm
  - GitHub Actions
draft: false
repo: https://github.com/jkrumm/rollhook-action
marketplace: https://github.com/marketplace/actions/rollhook-deploy
version: v1.12.3
dependentsNumber: "4"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the deployment of Docker images to a RollHook server. It builds the image, pushes it, and starts a rolling deploy process while streaming logs. The action handles OIDC tokens and token expiration by requesting a new token before each build and deploy. Deployments carry metadata about the commit, allowing for easy tracking in RollHook and GitHub's job summary. The service must be configured with a healthcheck and specific labels to allow deployments. It also supports cloudflare cache purging through optional inputs.
---


Version updated for **https://github.com/jkrumm/rollhook-action** to version **v1.12.3**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rollhook-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates the deployment of Docker images to a RollHook server. It builds the image, pushes it, and starts a rolling deploy process while streaming logs. The action handles OIDC tokens and token expiration by requesting a new token before each build and deploy. Deployments carry metadata about the commit, allowing for easy tracking in RollHook and GitHub's job summary. The service must be configured with a healthcheck and specific labels to allow deployments. It also supports cloudflare cache purging through optional inputs.

## What's Changed

## [1.12.3](https://github.com/jkrumm/rollhook-action/compare/v1.12.2...v1.12.3) (2027-01-01)


### Bug Fixes

* bump bundled undici to 6.29.2 ([d3b8e90](https://github.com/jkrumm/rollhook-action/commit/d3b8e90c36675530ae90da01756353cec2de6c4f))

