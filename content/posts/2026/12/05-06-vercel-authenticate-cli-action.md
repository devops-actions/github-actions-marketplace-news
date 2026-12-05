---
title: Authenticate Vercel CLI
date: 2026-12-05 06:38:15 +00:00
tags:
  - vercel
  - GitHub Actions
draft: false
repo: https://github.com/vercel/authenticate-cli-action
marketplace: https://github.com/marketplace/actions/authenticate-vercel-cli
version: v1.0.0
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  This GitHub Action authenticates the Vercel CLI using a GitHub OIDC token, allowing GitHub Workflows to deploy projects on Vercel without manual authentication. It requires setting up an OIDC policy and a repository variable for the team ID before adding the action to workflows.
---


Version updated for **https://github.com/vercel/authenticate-cli-action** to version **v1.0.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/authenticate-vercel-cli) to find the latest changes.

## Action Summary

This GitHub Action authenticates the Vercel CLI using a GitHub OIDC token, allowing GitHub Workflows to deploy projects on Vercel without manual authentication. It requires setting up an OIDC policy and a repository variable for the team ID before adding the action to workflows.

## What's Changed

- Drive the e2e through the Vercel CLI on uncurated-tests (#3) (1d60c0e)
- Document creating the policy with vercel oidc-policies (#2) (15f6494)
- Test Docker image publishing (VCR) and Sandbox creation (#1) (34fa136)
- Initial commit (cec4e78)
