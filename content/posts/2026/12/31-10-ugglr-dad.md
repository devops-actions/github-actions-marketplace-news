---
title: Dad review
date: 2026-12-31 10:46:28 +00:00
tags:
  - ugglr
  - GitHub Actions
draft: false
repo: https://github.com/ugglr/dad
marketplace: https://github.com/marketplace/actions/dad-review
version: v0.6.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Dad is an automated code review tool designed by a grizzled old-school engineer who prioritizes simplicity and correctness over complexity and abstraction layers. It evaluates changes before they are merged, requiring developers to ask themselves whether the change should exist and is built correctly before submitting it for review. The action helps maintain clean and efficient codebases by enforcing basic principles of software engineering.
---


Version updated for **https://github.com/ugglr/dad** to version **v0.6.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dad-review) to find the latest changes.

## Action Summary

Dad is an automated code review tool designed by a grizzled old-school engineer who prioritizes simplicity and correctness over complexity and abstraction layers. It evaluates changes before they are merged, requiring developers to ask themselves whether the change should exist and is built correctly before submitting it for review. The action helps maintain clean and efficient codebases by enforcing basic principles of software engineering.

## What's Changed

Fixes the GitHub Action. In 0.6.0 every review failed the check, even when Dad said "Ship it."

- **If you use the Action,** change `ugglr/dad@v0.6.0` to `ugglr/dad@v0.6.1` in your workflow.
- **Now tested on GitHub with a real Claude token:** a clean pull request passed and one with planted bugs failed, each with Dad's comment.
- **Cause:** Claude Code before 2.1.354 hides the tool Dad uses to hand over his verdict unless his `tools:` line names it. Now it does.

Nothing changes if you only use him locally.
