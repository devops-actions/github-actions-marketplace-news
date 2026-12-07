---
title: Private Terraform Registry credentials helper
date: 2026-12-07 14:22:59 +00:00
tags:
  - theindiehacker
  - GitHub Actions
draft: false
repo: https://github.com/theindiehacker/registry-action
marketplace: https://github.com/marketplace/actions/private-terraform-registry-credentials-helper
version: v7.0.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the retrieval of Private Terraform Module Registry modules without requiring manual token configuration. It uses a credentials helper to fetch tokens using GitHub Actions' ID token, simplifying module fetching in Terraform workflows. The action is particularly useful for organizations that manage their own Terraform registry and want to streamline module access in CI/CD pipelines.
---


Version updated for **https://github.com/theindiehacker/registry-action** to version **v7.0.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/private-terraform-registry-credentials-helper) to find the latest changes.

## Action Summary

This GitHub Action automates the retrieval of Private Terraform Module Registry modules without requiring manual token configuration. It uses a credentials helper to fetch tokens using GitHub Actions' ID token, simplifying module fetching in Terraform workflows. The action is particularly useful for organizations that manage their own Terraform registry and want to streamline module access in CI/CD pipelines.

## What's Changed

## What's Changed
* fix: 📦 リリースは、管理者が付けたタグから Release だけを作る by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/30
* test: 本物の registry のテストを、見本のパッケージに頼らない形にする by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/31
* chore(deps): update aws-actions/configure-aws-credentials action to v6.3.1 by @renovate-theindiehacker[bot] in https://github.com/theindiehacker/registry-action/pull/26
* chore(deps): update aws-actions/configure-aws-credentials action to v6.3.2 by @renovate-theindiehacker[bot] in https://github.com/theindiehacker/registry-action/pull/32
* feat!: publish.yml で、push する前に Trivy でイメージを検査する by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/33


**Full Changelog**: https://github.com/theindiehacker/registry-action/compare/v6.0.0...v7.0.0
