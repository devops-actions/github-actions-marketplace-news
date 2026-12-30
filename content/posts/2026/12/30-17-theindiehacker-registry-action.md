---
title: Private Terraform Registry credentials helper
date: 2026-12-30 17:50:47 +00:00
tags:
  - theindiehacker
  - GitHub Actions
draft: false
repo: https://github.com/theindiehacker/registry-action
marketplace: https://github.com/marketplace/actions/private-terraform-registry-credentials-helper
version: v7.2.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the retrieval of private Terraform modules from a registry without requiring manual token setup. It leverages Terraform's credentials helper to obtain an ID token from GitHub Actions, which is used by Terraform during module initialization to access the registry securely. The action supports uploading modules and Docker images to specific registries, as well as deploying them to Cloud Run.
---


Version updated for **https://github.com/theindiehacker/registry-action** to version **v7.2.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/private-terraform-registry-credentials-helper) to find the latest changes.

## Action Summary

This GitHub Action automates the retrieval of private Terraform modules from a registry without requiring manual token setup. It leverages Terraform's credentials helper to obtain an ID token from GitHub Actions, which is used by Terraform during module initialization to access the registry securely. The action supports uploading modules and Docker images to specific registries, as well as deploying them to Cloud Run.

## What's Changed

## What's Changed
* docs: 📝 push の例の変数を REGISTRY_WIF_PROVIDER_NAME にする by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/39
* feat: ✨ upload.yml で、呼んでいるモジュールごと 1 つにまとめて上げられるようにする by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/40


**Full Changelog**: https://github.com/theindiehacker/registry-action/compare/v7.1.0...v7.2.0
