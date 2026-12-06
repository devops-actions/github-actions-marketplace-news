---
title: Versyka — AI model retirements and SDK upgrades
date: 2026-12-06 22:31:10 +00:00
tags:
  - versyka
  - GitHub Actions
draft: false
repo: https://github.com/versyka/versyka-action
marketplace: https://github.com/marketplace/actions/versyka-ai-model-retirements-and-sdk-upgrades
version: v1.1.4
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Versyka GitHub Action checks pull requests for retired AI models and outdated API SDKs, helping developers identify issues before they cause production failures. It supports identifying both model IDs that are retired or retiring and APIs that are major versions behind, with options to fail the build based on these criteria and provide annotations in the pull request.
---


Version updated for **https://github.com/versyka/versyka-action** to version **v1.1.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/versyka-ai-model-retirements-and-sdk-upgrades) to find the latest changes.

## Action Summary

The Versyka GitHub Action checks pull requests for retired AI models and outdated API SDKs, helping developers identify issues before they cause production failures. It supports identifying both model IDs that are retired or retiring and APIs that are major versions behind, with options to fail the build based on these criteria and provide annotations in the pull request.

## What's Changed

A capitalised word with no hyphen is no longer read as a model ID. `'Ada'` (Ada County, Idaho, in a list of counties) used to be reported as OpenAI's retired `ada` model; API calls pass these IDs in lowercase, so `"ada"` and `"davinci"` in code are still caught.

Existing model IDs are matched exactly as before otherwise. Workflows on `versyka/versyka-action@v1` get this automatically.
