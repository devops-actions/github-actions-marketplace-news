---
title: StackGen Auth
date: 2026-12-12 14:57:55 +00:00
tags:
  - stackgenhq
  - GitHub Actions
draft: false
repo: https://github.com/stackgenhq/auth
marketplace: https://github.com/marketplace/actions/stackgen-auth
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action authenticates GitHub Actions workflows to StackGen using workload identity federation. It trades the job's OIDC token for a short-lived StackGen token, preventing sensitive API keys from being stored in GitHub. The action helps automate authentication tasks and ensures secure access to resources within StackGen workspaces based on defined trust policies.
---


Version updated for **https://github.com/stackgenhq/auth** to version **v1.0.0**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/stackgen-auth) to find the latest changes.

## Action Summary

This GitHub Action authenticates GitHub Actions workflows to StackGen using workload identity federation. It trades the job's OIDC token for a short-lived StackGen token, preventing sensitive API keys from being stored in GitHub. The action helps automate authentication tasks and ensures secure access to resources within StackGen workspaces based on defined trust policies.

## What's Changed

First release. Exchange the job's GitHub OIDC token for a short-lived StackGen token under a trust policy (RFC 8693). No StackGen secret stored in GitHub.

```yaml
permissions:
  id-token: write
steps:
  - uses: stackgenhq/auth@v1
    with:
      trust-policy-id: ${{ vars.STACKGEN_TRUST_POLICY_ID }}
      audience: ${{ vars.STACKGEN_AUDIENCE }}
```

See the [README](https://github.com/stackgenhq/auth#readme) and [CHANGELOG](https://github.com/stackgenhq/auth/blob/v1.0.0/CHANGELOG.md).
