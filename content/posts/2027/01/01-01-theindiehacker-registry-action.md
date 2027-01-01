---
title: Private Terraform Registry credentials helper
date: 2027-01-01 01:53:59 +00:00
tags:
  - theindiehacker
  - GitHub Actions
draft: false
repo: https://github.com/theindiehacker/registry-action
marketplace: https://github.com/marketplace/actions/private-terraform-registry-credentials-helper
version: v7.3.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of obtaining private Terraform Module Registry modules without needing to specify a token. It uses Terraform's credentials helper to fetch tokens directly from GitHub Actions' ID tokens, simplifying the integration of registry access into CI/CD workflows. The action supports various reusable workflows for uploading modules and Docker images, as well as deploying them to cloud services like Cloud Run.
---


Version updated for **https://github.com/theindiehacker/registry-action** to version **v7.3.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/private-terraform-registry-credentials-helper) to find the latest changes.

## Action Summary

This GitHub Action automates the process of obtaining private Terraform Module Registry modules without needing to specify a token. It uses Terraform's credentials helper to fetch tokens directly from GitHub Actions' ID tokens, simplifying the integration of registry access into CI/CD workflows. The action supports various reusable workflows for uploading modules and Docker images, as well as deploying them to cloud services like Cloud Run.

## What's Changed

## What's Changed
* fix: 🩹 置き場を待つ間に切れるトークンを取り直す by @gtaiyou24 in https://github.com/theindiehacker/registry-action/pull/42


**Full Changelog**: https://github.com/theindiehacker/registry-action/compare/v7.3.0...v7.3.1
