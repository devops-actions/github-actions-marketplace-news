---
title: skill-xray scan
date: 2026-12-10 14:39:48 +00:00
tags:
  - yashgupta-11
  - GitHub Actions
draft: false
repo: https://github.com/yashgupta-11/skill-xray-action
marketplace: https://github.com/marketplace/actions/skill-xray-scan
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `skill-xray scan` GitHub Action automates static code analysis of agent skills, MCP configs, and Claude plugins using the skill-xray tool. It ensures that security vulnerabilities are identified in a repository's codebase, reports findings to GitHub code scanning for visibility and enforcement. The action runs offline and focuses only on the static stage of skill-xray, providing detailed SARIF reports with scan exit codes and annotations on pull requests for easy identification and remediation.
---


Version updated for **https://github.com/yashgupta-11/skill-xray-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skill-xray-scan) to find the latest changes.

## Action Summary

The `skill-xray scan` GitHub Action automates static code analysis of agent skills, MCP configs, and Claude plugins using the skill-xray tool. It ensures that security vulnerabilities are identified in a repository's codebase, reports findings to GitHub code scanning for visibility and enforcement. The action runs offline and focuses only on the static stage of skill-xray, providing detailed SARIF reports with scan exit codes and annotations on pull requests for easy identification and remediation.

## What's Changed

First release. Runs skill-xray 0.1.1's static scan on a path in the repository, fails at a severity threshold (default high), and uploads SARIF to code scanning with paths relative to the repository root. Use it as `yashgupta-11/skill-xray-action@v1`.
