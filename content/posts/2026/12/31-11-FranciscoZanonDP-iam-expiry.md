---
title: iam-expiry
date: 2026-12-31 11:04:27 +00:00
tags:
  - FranciscoZanonDP
  - GitHub Actions
draft: false
repo: https://github.com/FranciscoZanonDP/iam-expiry
marketplace: https://github.com/marketplace/actions/iam-expiry
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `iam-expiry` scans AWS IAM access to identify time-limited permissions and policies, including overdue, expired, and soon-to-end items. It helps automate the detection of unnecessary or outdated access within an account, ensuring that resources are managed efficiently and securely. The action supports configuration options for specifying days to consider, additional tags for expiration dates, and whether to fail the job if issues are found.
---


Version updated for **https://github.com/FranciscoZanonDP/iam-expiry** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/iam-expiry) to find the latest changes.

## Action Summary

The GitHub Action `iam-expiry` scans AWS IAM access to identify time-limited permissions and policies, including overdue, expired, and soon-to-end items. It helps automate the detection of unnecessary or outdated access within an account, ensuring that resources are managed efficiently and securely. The action supports configuration options for specifying days to consider, additional tags for expiration dates, and whether to fail the job if issues are found.

## What's Changed

First release, and the first one available as a GitHub Action.

iam-expiry lists time-limited AWS IAM access: what expired and was never cleaned up, what is about to end, and what was meant to end but didn't. It is read-only.

- **Command line:** scans inline policies, customer managed policies, role trust policies and expiry tags with a single AWS call.
- **GitHub Action:** runs the scan on a schedule, writes the report to the job summary and fails the job when something needs attention. See the [setup](https://github.com/FranciscoZanonDP/iam-expiry#github-action).

Use the action in a private repository: its log and summary list IAM user, role and policy names.

