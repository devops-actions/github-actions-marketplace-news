---
title: Crela Release
date: 2026-12-30 17:42:53 +00:00
tags:
  - crela-io
  - GitHub Actions
draft: false
repo: https://github.com/crela-io/release-action
marketplace: https://github.com/marketplace/actions/crela-release
version: v1.2.2
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the process of submitting a portable build to Crela, a marketplace for reviewed desktop software. It takes the build folder from your release workflow, uploads it as a new version, and ensures that all required files (including lockfiles) are included in the submission. The action helps streamline the release process by reducing manual errors and ensuring that the uploaded builds meet Crela's review requirements.
---


Version updated for **https://github.com/crela-io/release-action** to version **v1.2.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/crela-release) to find the latest changes.

## Action Summary

This GitHub Action automates the process of submitting a portable build to Crela, a marketplace for reviewed desktop software. It takes the build folder from your release workflow, uploads it as a new version, and ensures that all required files (including lockfiles) are included in the submission. The action helps streamline the release process by reducing manual errors and ensuring that the uploaded builds meet Crela's review requirements.

## What's Changed

- Shorter action description, so the action can be listed in the GitHub Marketplace.
- The action now calls the canonical API paths `/api/agent/uploads/presign` and `/api/agent/software/{id}/builds`. Inputs and outputs are unchanged.
- README links point to crela.io as before.
