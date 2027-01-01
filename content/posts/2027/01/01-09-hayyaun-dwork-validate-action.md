---
title: Dwork Validate
date: 2027-01-01 09:15:09 +00:00
tags:
  - hayyaun
  - GitHub Actions
draft: false
repo: https://github.com/hayyaun/dwork-validate-action
marketplace: https://github.com/marketplace/actions/dwork-validate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks Dwork configuration during pull requests for one or more workspace directories, validating syntax and dependencies without executing commands or inspecting workloads. It supports monorepo configurations and defaults to the checkout root if no directories are specified. The action ensures that configuration files are valid and supported before proceeding with validation, with options for debugging and logging detailed diagnostics.
---


Version updated for **https://github.com/hayyaun/dwork-validate-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dwork-validate) to find the latest changes.

## Action Summary

This GitHub Action checks Dwork configuration during pull requests for one or more workspace directories, validating syntax and dependencies without executing commands or inspecting workloads. It supports monorepo configurations and defaults to the checkout root if no directories are specified. The action ensures that configuration files are valid and supported before proceeding with validation, with options for debugging and logging detailed diagnostics.

## What's Changed

First stable release of Dwork Validate for GitHub Actions.

- Validate `dwork.yml` workspace configuration and referenced Compose services in CI.
- Detect invalid or missing service references without starting or stopping workloads.
- Report validation failures as actionable CI errors.

Tested with the hosted GitHub Actions runner. See the [README](https://github.com/hayyaun/dwork-validate-action#readme) for usage and inputs. MIT licensed.
