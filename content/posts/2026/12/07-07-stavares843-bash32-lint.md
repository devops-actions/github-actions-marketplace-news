---
title: bash32-lint
date: 2026-12-07 07:00:28 +00:00
tags:
  - stavares843
  - GitHub Actions
draft: false
repo: https://github.com/stavares843/bash32-lint
marketplace: https://github.com/marketplace/actions/bash32-lint
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The bash32-lint action is a tool that checks Bash scripts for compatibility with macOS's `/bin/bash` version 3.2, which is used by older versions of macOS and some CI environments. It identifies potential issues such as syntax errors, behavior changes, and unbound variables due to the limitations of 3.2 bash. The action supports checking files and directories, ignoring specific rules, and running scripts under a real 3.2 bash environment.
---


Version updated for **https://github.com/stavares843/bash32-lint** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bash32-lint) to find the latest changes.

## Action Summary

The bash32-lint action is a tool that checks Bash scripts for compatibility with macOS's `/bin/bash` version 3.2, which is used by older versions of macOS and some CI environments. It identifies potential issues such as syntax errors, behavior changes, and unbound variables due to the limitations of 3.2 bash. The action supports checking files and directories, ignoring specific rules, and running scripts under a real 3.2 bash environment.

## What's Changed

First release: a static check for bash constructs that break on macOS's /bin/bash 3.2, a runner under a real bash 3.2, a GitHub Action and pre-commit hooks.
