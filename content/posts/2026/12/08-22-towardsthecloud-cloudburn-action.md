---
title: CloudBurn Scan
date: 2026-12-08 22:54:26 +00:00
tags:
  - towardsthecloud
  - GitHub Actions
draft: false
repo: https://github.com/towardsthecloud/cloudburn-action
marketplace: https://github.com/marketplace/actions/cloudburn-scan
version: v1.0.12
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates Terraform and CloudFormation cost scanning using the CloudBurn tool. It checks AWS costs in pull requests and CI jobs, annotating findings inline, updating a sticky comment on PRs, and optionally failing the job based on severity thresholds. The action bundles the CloudBurn CLI at release time and requires the `pull-requests: write` permission to post comments. Users can specify inputs for rule IDs, service inclusion, fail-on policies, and more through configuration files or inline settings.
---


Version updated for **https://github.com/towardsthecloud/cloudburn-action** to version **v1.0.12**.
- This publisher is shown as 'verified' by GitHub.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cloudburn-scan) to find the latest changes.

## Action Summary

This GitHub Action automates Terraform and CloudFormation cost scanning using the CloudBurn tool. It checks AWS costs in pull requests and CI jobs, annotating findings inline, updating a sticky comment on PRs, and optionally failing the job based on severity thresholds. The action bundles the CloudBurn CLI at release time and requires the `pull-requests: write` permission to post comments. Users can specify inputs for rule IDs, service inclusion, fail-on policies, and more through configuration files or inline settings.

## What's Changed

### Patch Changes

- Updated dependencies [[`073099f`](https://github.com/towardsthecloud/cloudburn/commit/073099fa783c2a8fc703068539698a21d87f6588)]:
  - @cloudburn/sdk@0.38.8

