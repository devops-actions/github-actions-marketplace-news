---
title: ponton jobs
date: 2026-12-09 06:59:15 +00:00
tags:
  - theMackabu
  - GitHub Actions
draft: false
repo: https://github.com/theMackabu/ponton
marketplace: https://github.com/marketplace/actions/ponton-jobs
version: v0.1.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, ponton, provides a scriptable, push-triggered CI server that automates the execution of TypeScript-based jobs in a repository. It allows users to run these jobs locally using Node.js, git, and Docker (optional), or start a server to trigger runs on remote repositories via GitHub Actions. The action supports various functionalities such as job automation, logging, step tracking, gauge reporting, and annotation display over an HTTP API, making it suitable for both local development and continuous integration in a CI/CD pipeline.
---


Version updated for **https://github.com/theMackabu/ponton** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ponton-jobs) to find the latest changes.

## Action Summary

This GitHub Action, ponton, provides a scriptable, push-triggered CI server that automates the execution of TypeScript-based jobs in a repository. It allows users to run these jobs locally using Node.js, git, and Docker (optional), or start a server to trigger runs on remote repositories via GitHub Actions. The action supports various functionalities such as job automation, logging, step tracking, gauge reporting, and annotation display over an HTTP API, making it suitable for both local development and continuous integration in a CI/CD pipeline.

## What's Changed

## ponton 0.1.1

Fixes the npm package, which installed without the `ponton` command.

### Fixed

- **`ponton` command missing after `npm install`.** npm removed the `bin` entry from 0.1.0 at publish time because its path was written with a leading `./`. The command is back in 0.1.1. Nothing else changed.

### Upgrading

Use 0.1.1 instead of 0.1.0:

    npm install -g ponton@0.1.1

The GitHub Action and running from a checkout were not affected.
