---
title: skillchecker
date: 2027-01-01 10:13:28 +00:00
tags:
  - yaooqinn
  - GitHub Actions
draft: false
repo: https://github.com/yaooqinn/skillchecker
marketplace: https://github.com/marketplace/actions/skillchecker
version: v0.27.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The skillchecker GitHub Action is a linter tool that checks agent skill files (`SKILL.md`) and context files against various rules, including those from the Agent Skills specification and custom rules. It automates the process of verifying compliance with these rules across different hosts (e.g., Claude Code, GitHub Copilot, Codex) and provides detailed reports in text, JSON, SARIF, GitHub Workflow commands, and Azure Pipelines logging formats. The tool runs on local machines and CI/CD environments and helps ensure that agent skills meet the specified requirements while also providing flexibility for custom rule configurations.
---


Version updated for **https://github.com/yaooqinn/skillchecker** to version **v0.27.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillchecker) to find the latest changes.

## Action Summary

The skillchecker GitHub Action is a linter tool that checks agent skill files (`SKILL.md`) and context files against various rules, including those from the Agent Skills specification and custom rules. It automates the process of verifying compliance with these rules across different hosts (e.g., Claude Code, GitHub Copilot, Codex) and provides detailed reports in text, JSON, SARIF, GitHub Workflow commands, and Azure Pipelines logging formats. The tool runs on local machines and CI/CD environments and helps ensure that agent skills meet the specified requirements while also providing flexibility for custom rule configurations.

## What's Changed

## What's Changed
* Judge server identity: record the backends, devices and CPU features the binary uses by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/526
* Judge server identity: record a backend with no features; refuse a probe that cannot be set up by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/527
* VS Code eval-trigger spike: record the findings; align the vscode skill rules (#181) by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/528
* Complete the 0.27.0 notes: judge server identity, trial counts with all 32 repositories by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/529
* Release 0.27.0 by @yaooqinn in https://github.com/yaooqinn/skillchecker/pull/530


**Full Changelog**: https://github.com/yaooqinn/skillchecker/compare/v0.26.0...v0.27.0
