---
title: "iam-mantis"
date: 2027-01-01 22:54:10 +00:00
tags:
  - "HaeDalWang"
  - GitHub Actions
draft: false
repo: "https://github.com/HaeDalWang/iam-mantis"
marketplace: "https://github.com/marketplace/actions/iam-mantis"
version: "v0.1.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The iam-mantis action automatically analyzes AWS IAM policies and Terraform plans to identify changes, ensuring that access permissions do not inadvertently broaden or allow unintended actions. It reads policy files offline without needing an AWS account, providing a request for every change and showing examples of what the allowed access entails. This helps in detecting potential security issues early during pull requests and pipeline stages."
---


Version updated for **https://github.com/HaeDalWang/iam-mantis** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/iam-mantis) to find the latest changes.

## Action Summary

The iam-mantis action automatically analyzes AWS IAM policies and Terraform plans to identify changes, ensuring that access permissions do not inadvertently broaden or allow unintended actions. It reads policy files offline without needing an AWS account, providing a request for every change and showing examples of what the allowed access entails. This helps in detecting potential security issues early during pull requests and pipeline stages.

## What's Changed

Fixes the GitHub Action: GitHub could not load `action.yml` of 0.1.0. The command line tool is unchanged, see [0.1.0](https://github.com/HaeDalWang/iam-mantis/releases/tag/v0.1.0) for what it does.

If it is wrong about one of your policies, [please say so](https://github.com/HaeDalWang/iam-mantis/issues/new/choose).

Check where a file was built: `gh attestation verify <file> --repo HaeDalWang/iam-mantis`

