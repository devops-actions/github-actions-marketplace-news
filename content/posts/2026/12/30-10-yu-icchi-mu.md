---
title: mu action
date: 2026-12-30 10:08:52 +00:00
tags:
  - yu-icchi
  - GitHub Actions
draft: false
repo: https://github.com/yu-icchi/mu
marketplace: https://github.com/marketplace/actions/mu-action
version: mu/v0.0.13
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action mu automates Terraform pull request workflows, including auto-planning changes when a pull request is opened or updated. It posts the plan as a comment, and applies exactly that plan when someone comments `mu apply`. The tool uses GitHub Actions artifacts to store plans and project locks, ensuring state lives in the cloud without needing a separate server.
---


Version updated for **https://github.com/yu-icchi/mu** to version **mu/v0.0.13**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mu-action) to find the latest changes.

## Action Summary

The GitHub Action mu automates Terraform pull request workflows, including auto-planning changes when a pull request is opened or updated. It posts the plan as a comment, and applies exactly that plan when someone comments `mu apply`. The tool uses GitHub Actions artifacts to store plans and project locks, ensuring state lives in the cloud without needing a separate server.

## What's Changed

- fix: Do not save the plan of older code as the plan of the latest commit (#45) (972da31)
- fix: Apply only plans of the latest commit, and keep the plans that succeeded (#44) (d9db750)
- fix: Show whole plans in comments, select workspaces after init, and check the config (#43) (1c33c0f)
- fix: Harden approvals, the GitHub token, the mu binary and plan artifacts (#42) (1871eba)
- docs: Update the versions in the README to v0.0.12 (#41) (a8de340)
- chore: Update mu version to v0.0.12 (#40) (7c48b6d)
- fix: Ignore artifacts uploaded by workflow runs for forks (#39) (d5773ff)
- feat: Mask sensitive values in Terraform output (#38) (83520dd)
- chore: Move the major version tag with the gh CLI (#37) (e6b9bee)
- chore: Update mu version to v0.0.11 (#36) (d6cb65b)
