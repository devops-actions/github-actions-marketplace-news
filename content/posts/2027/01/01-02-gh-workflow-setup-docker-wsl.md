---
title: Set up Docker in WSL on Windows
date: 2027-01-01 02:36:38 +00:00
tags:
  - gh-workflow
  - GitHub Actions
draft: false
repo: https://github.com/gh-workflow/setup-docker-wsl
marketplace: https://github.com/marketplace/actions/set-up-docker-in-wsl-on-windows
version: v1.0.20
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action sets up Docker in WSL on a Windows GitHub Actions runner using Skrog. It automates the installation and configuration of Docker, allowing Docker commands to be executed from later workflow steps. The action enables Unix socket access for Docker Engine and verifies its functionality. On persistent self-hosted runners, it stops the Docker Engine before installing Skrog to preserve a running Docker engine.
---


Version updated for **https://github.com/gh-workflow/setup-docker-wsl** to version **v1.0.20**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-docker-in-wsl-on-windows) to find the latest changes.

## Action Summary

This GitHub Action sets up Docker in WSL on a Windows GitHub Actions runner using Skrog. It automates the installation and configuration of Docker, allowing Docker commands to be executed from later workflow steps. The action enables Unix socket access for Docker Engine and verifies its functionality. On persistent self-hosted runners, it stops the Docker Engine before installing Skrog to preserve a running Docker engine.

## What's Changed

## What's Changed
* chore(deps): bump peter-evans/create-pull-request from 8.1.4 to 8.1.5 in the github-actions group by @dependabot[bot] in https://github.com/gh-workflow/setup-docker-wsl/pull/38


**Full Changelog**: https://github.com/gh-workflow/setup-docker-wsl/compare/v1.0.19...v1.0.20
