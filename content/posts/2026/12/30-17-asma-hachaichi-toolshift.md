---
title: toolshift for MCP
date: 2026-12-30 17:20:28 +00:00
tags:
  - asma-hachaichi
  - GitHub Actions
draft: false
repo: https://github.com/asma-hachaichi/toolshift
marketplace: https://github.com/marketplace/actions/toolshift-for-mcp
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **toolshift automates the process of evaluating changes to codebase tools that influence model outputs, enabling developers to detect unintended shifts in behavior before merging pull requests. It compares changes between main and pull request branches by running test prompts against tool configurations and flags significant alterations.**
  
  This action helps ensure that changes do not inadvertently alter model behaviors, thereby enhancing the reliability and predictability of AI-driven systems through early detection of potential regressions.
---


Version updated for **https://github.com/asma-hachaichi/toolshift** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/toolshift-for-mcp) to find the latest changes.

## Action Summary

**toolshift automates the process of evaluating changes to codebase tools that influence model outputs, enabling developers to detect unintended shifts in behavior before merging pull requests. It compares changes between main and pull request branches by running test prompts against tool configurations and flags significant alterations.**

This action helps ensure that changes do not inadvertently alter model behaviors, thereby enhancing the reliability and predictability of AI-driven systems through early detection of potential regressions.

## What's Changed

- One action for both workflows, `asma-hachaichi/toolshift@<version>`, ready for the GitHub
  Marketplace. It runs `action/snapshot` or `action/evaluate` depending on the workflow, and
  stops before running a pull request's code if that job was given a model key. Workflows that
  use the two actions directly need no change.


