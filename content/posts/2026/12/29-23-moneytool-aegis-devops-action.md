---
title: Aegis-DevOps Plan Check
date: 2026-12-29 23:34:09 +00:00
tags:
  - moneytool
  - GitHub Actions
draft: false
repo: https://github.com/moneytool/aegis-devops-action
marketplace: https://github.com/marketplace/actions/aegis-devops-plan-check
version: v1.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the policy check for Terraform or OpenTofu plans before they are applied, ensuring compliance with specified rules and blocking changes that do not pass. It helps prevent unauthorized modifications to infrastructure by running policies stored in the repository and signing them using a private key. The action can be configured to block or escalate changes based on predefined policies and provides detailed feedback through comments if applicable.
---


Version updated for **https://github.com/moneytool/aegis-devops-action** to version **v1.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-devops-plan-check) to find the latest changes.

## Action Summary

This GitHub Action automates the policy check for Terraform or OpenTofu plans before they are applied, ensuring compliance with specified rules and blocking changes that do not pass. It helps prevent unauthorized modifications to infrastructure by running policies stored in the repository and signing them using a private key. The action can be configured to block or escalate changes based on predefined policies and provides detailed feedback through comments if applicable.

## What's Changed

Runs [aegis-devops 1.7.0](https://github.com/moneytool/aegis-devops/releases/tag/v1.7.0) by default (`aegis-version: 1.7.0`).

- **Inputs and outputs are unchanged** from v1.8.0.
- **What 1.7.0 changes:** more `kubectl` and `aws` commands are blocked or ask in the command check and the agent hooks, for example deletions of namespaces the command does not name, aws targets given in a file, and rules that name a Kubernetes kind by its short name or API group. The Terraform plan check this Action runs is unchanged. Pin `aegis-version: 1.6.0` to keep the old version.

