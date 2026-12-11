---
title: Apply Repository Settings
date: 2026-12-11 07:06:40 +00:00
tags:
  - simbo-actions
  - GitHub Actions
draft: false
repo: https://github.com/simbo-actions/apply-repository-settings
marketplace: https://github.com/marketplace/actions/apply-repository-settings
version: v1.0.10
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the configuration of repository settings such as issues and wiki visibility, squash merge, secret scanning, actions permissions, rulesets, labels, environments, and more. It reads the current settings and only changes those that differ from the specified configuration in a YAML file, ensuring settings are kept as code and reducing manual errors.
---


Version updated for **https://github.com/simbo-actions/apply-repository-settings** to version **v1.0.10**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/apply-repository-settings) to find the latest changes.

## Action Summary

This GitHub Action automates the configuration of repository settings such as issues and wiki visibility, squash merge, secret scanning, actions permissions, rulesets, labels, environments, and more. It reads the current settings and only changes those that differ from the specified configuration in a YAML file, ensuring settings are kept as code and reducing manual errors.

## What's Changed


### Patch Changes

- 841d8e9: Update dependencies.

  - `@simbo/github-actions-utils` ^1.2.1
  - Indirect dependencies in the lockfile, among them `undici` 6.29.2 with fixes
    for four security vulnerabilities.


