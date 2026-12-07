---
title: SFDX Agent Deploy
date: 2026-12-07 14:25:01 +00:00
tags:
  - svierk
  - GitHub Actions
draft: false
repo: https://github.com/svierk/sfdx-agent-deploy
marketplace: https://github.com/marketplace/actions/sfdx-agent-deploy
version: v1.1.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the deployment of Salesforce Agentforce agents and their associated tests to a target organization. It handles publishing, activating, and deploying agents in a single flow, addressing common issues with agent deployment workflows. The action supports deploying agents during pull requests and provides dry-run functionality for validating agent scripts without saving them.
---


Version updated for **https://github.com/svierk/sfdx-agent-deploy** to version **v1.1.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sfdx-agent-deploy) to find the latest changes.

## Action Summary

This GitHub Action automates the deployment of Salesforce Agentforce agents and their associated tests to a target organization. It handles publishing, activating, and deploying agents in a single flow, addressing common issues with agent deployment workflows. The action supports deploying agents during pull requests and provides dry-run functionality for validating agent scripts without saving them.

## What's Changed

- publish and validate authoring bundles from any package directory: the Salesforce CLI looks only in the default one, so the action makes the bundle's package directory the default for that command and restores sfdx-project.json afterwards

**Full Changelog**: https://github.com/svierk/sfdx-agent-deploy/compare/v1.1.0...v1.1.1
