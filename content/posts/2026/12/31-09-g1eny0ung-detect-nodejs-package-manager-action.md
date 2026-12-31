---
title: Detect nodejs package manager
date: 2026-12-31 09:09:11 +00:00
tags:
  - g1eny0ung
  - GitHub Actions
draft: false
repo: https://github.com/g1eny0ung/detect-nodejs-package-manager-action
marketplace: https://github.com/marketplace/actions/detect-nodejs-package-manager
version: v1.1.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action detects the node.js package manager used by a project and can automatically generate actions based on the detected package manager. It supports various lockfiles such as `bun.lock`, `pnpm-lock.yaml`, `yarn.lock`, and `package-lock.json`. The action outputs the detected package manager name and can also save it to an environment variable for use in subsequent steps.
---


Version updated for **https://github.com/g1eny0ung/detect-nodejs-package-manager-action** to version **v1.1.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/detect-nodejs-package-manager) to find the latest changes.

## Action Summary

This GitHub Action detects the node.js package manager used by a project and can automatically generate actions based on the detected package manager. It supports various lockfiles such as `bun.lock`, `pnpm-lock.yaml`, `yarn.lock`, and `package-lock.json`. The action outputs the detected package manager name and can also save it to an environment variable for use in subsequent steps.

## What's Changed

## What's Changed

- Add support for Bun by detecting `bun.lock`.
- Improve environment variable handling.
- Simplify CI tests and upgrade actions/checkout to v7.
- Update documentation and usage examples.

**Full Changelog**: https://github.com/g1eny0ung/detect-nodejs-package-manager-action/compare/v1.0.2...v1.1.0
