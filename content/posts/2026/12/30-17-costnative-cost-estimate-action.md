---
title: Costnative Cost Estimate
date: 2026-12-30 17:16:44 +00:00
tags:
  - costnative
  - GitHub Actions
draft: false
repo: https://github.com/costnative/cost-estimate-action
marketplace: https://github.com/marketplace/actions/costnative-cost-estimate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `Costnative Cost Estimate` automatically posts Terraform pull request cost estimates from Infracost to Costnative, allowing users to see estimated monthly changes next to their cloud bills. It runs at the submission and apply stages of workflows, replacing previous estimates until the change is applied. This helps in managing costs effectively by tracking estimated savings and required tags directly within GitHub Pull Requests.
---


Version updated for **https://github.com/costnative/cost-estimate-action** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/costnative-cost-estimate) to find the latest changes.

## Action Summary

The GitHub Action `Costnative Cost Estimate` automatically posts Terraform pull request cost estimates from Infracost to Costnative, allowing users to see estimated monthly changes next to their cloud bills. It runs at the submission and apply stages of workflows, replacing previous estimates until the change is applied. This helps in managing costs effectively by tracking estimated savings and required tags directly within GitHub Pull Requests.

## What's Changed

- Initial release of Costnative Cost Estimate, a GitHub Action that posts Terraform pull requests' Infracost estimates to Costnative.
- Adds `submit` and `apply` values for `mode`, covering the pull request and the run after `terraform apply`.
- Adds `comment`, `fail-above` and `savings-findings` to show planned cost, enforce a limit and list open savings findings.
- Adds `tag-policy` to check new resources for required tags, and outputs `cost-estimate-id`, `monthly-change` and `tag-policy-misses`.
- To use this release: `uses: costnative/cost-estimate-action@14edf51ccae70923a9f7249401f4b50078b40511 # v0.1.0`

