---
title: "fastry Deploy Marker & Post-Deploy Scan"
date: 2027-01-02 01:51:31 +00:00
tags:
  - "fastry-com"
  - GitHub Actions
draft: false
repo: "https://github.com/fastry-com/deploy-marker-action"
marketplace: "https://github.com/marketplace/actions/fastry-deploy-marker-post-deploy-scan"
version: "v1.1.0"
dependentsNumber: "?"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action automates the process of marking deployments in the [fastry](https://fastry.com) monitoring platform and triggering post-deploy browser scans. It captures necessary metadata from GitHub Actions runs, handles API key authentication, and supports both single URLs and multiple monitors. The action also offers features like automatic retries, zero-config setup, and detailed job summaries for easy integration into continuous deployment workflows."
---


Version updated for **https://github.com/fastry-com/deploy-marker-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fastry-deploy-marker-post-deploy-scan) to find the latest changes.

## Action Summary

This GitHub Action automates the process of marking deployments in the [fastry](https://fastry.com) monitoring platform and triggering post-deploy browser scans. It captures necessary metadata from GitHub Actions runs, handles API key authentication, and supports both single URLs and multiple monitors. The action also offers features like automatic retries, zero-config setup, and detailed job summaries for easy integration into continuous deployment workflows.

## What's Changed

### What's New in v1.1.0
- Sends `"source": "github_actions"` so deployments recorded by this Action appear distinctly as **GitHub Actions** in fastry.com (separate from repository webhooks and generic API calls).
- Uses the first non-empty line (subject) of `head_commit.message` when auto-deriving `message`, keeping the deployments table and detail heading concise.
- Respects `fail-on-error: false` even when `api-key` is empty/unset (logs a clear warning instead of breaking the workflow).

Moving tag `v1` has been updated to `v1.1.0`.
