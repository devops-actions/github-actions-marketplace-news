---
title: "ADR governance"
date: 2027-01-02 09:40:06 +00:00
tags:
  - "kothar-hq"
  - GitHub Actions
draft: false
repo: "https://github.com/kothar-hq/adr-governance"
marketplace: "https://github.com/marketplace/actions/adr-governance"
version: "v1.0.0"
dependentsNumber: "3"
actionType: "Composite"
actionSummary: "The GitHub Action `adr-governance` ensures that Architecture Decision Records (ADRs) in a repository are properly managed and validated. It maintains the integrity of ADRs by preventing them from being rewritten, keeping proposed ADRs off the main branch, and ensuring the index is complete. The action automates these governance tasks and provides clear rules for managing ADRs through workflows or pre-commit hooks."
---


Version updated for **https://github.com/kothar-hq/adr-governance** to version **v1.0.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/adr-governance) to find the latest changes.

## Action Summary

The GitHub Action `adr-governance` ensures that Architecture Decision Records (ADRs) in a repository are properly managed and validated. It maintains the integrity of ADRs by preventing them from being rewritten, keeping proposed ADRs off the main branch, and ensuring the index is complete. The action automates these governance tasks and provides clear rules for managing ADRs through workflows or pre-commit hooks.

## What's Changed

The first release: the ADR rules of [PLT-0001](https://github.com/kothar-hq/adr-governance/blob/v1.0.0/docs/adr/platform/PLT-0001-shared-adr-rules.md), as a composite action and a pre-commit hook. The [README](https://github.com/kothar-hq/adr-governance/blob/v1.0.0/README.md) shows how to use them.
