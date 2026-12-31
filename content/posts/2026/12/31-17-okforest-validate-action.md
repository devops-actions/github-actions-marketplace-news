---
title: OKForest Validate
date: 2026-12-31 17:55:34 +00:00
tags:
  - okforest
  - GitHub Actions
draft: false
repo: https://github.com/okforest/validate-action
marketplace: https://github.com/marketplace/actions/okforest-validate
version: v2.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action validates Open Knowledge Format (OKF) trees on pull requests to ensure conformance with OKF's specification and conventions. It scans for secrets such as passwords, API keys, and tokens, performs syntax checks for D2 and Mermaid diagrams, and annotates findings on file lines. The action fails the job if errors are found but allows warnings and info by default.
---


Version updated for **https://github.com/okforest/validate-action** to version **v2.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/okforest-validate) to find the latest changes.

## Action Summary

This GitHub Action validates Open Knowledge Format (OKF) trees on pull requests to ensure conformance with OKF's specification and conventions. It scans for secrets such as passwords, API keys, and tokens, performs syntax checks for D2 and Mermaid diagrams, and annotates findings on file lines. The action fails the job if errors are found but allows warnings and info by default.

## What's Changed


### Patch Changes

- 8903ba8: The action's description and messages say "secrets scan" rather than "secret scan", matching the `secrets-scan` input. Nothing else changes.


