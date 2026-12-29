---
title: Costroid cost check
date: 2026-12-29 17:40:55 +00:00
tags:
  - Costroid
  - GitHub Actions
draft: false
repo: https://github.com/Costroid/costroid-action
marketplace: https://github.com/marketplace/actions/costroid-cost-check
version: v1.0.0-alpha.76
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `Costroid/costroid/action`, is designed to monitor and enforce budget limits on AI coding agents used in pull requests within a team. It automates the calculation of costs incurred by these agents and posts the results directly to pull request comments, allowing teams to ensure they stay within allocated budgets. The action supports various AI coding agents like Claude Code and Codex, recording token usage per class for analysis.
---


Version updated for **https://github.com/Costroid/costroid-action** to version **v1.0.0-alpha.76**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/costroid-cost-check) to find the latest changes.

## Action Summary

This GitHub Action, `Costroid/costroid/action`, is designed to monitor and enforce budget limits on AI coding agents used in pull requests within a team. It automates the calculation of costs incurred by these agents and posts the results directly to pull request comments, allowing teams to ensure they stay within allocated budgets. The action supports various AI coding agents like Claude Code and Codex, recording token usage per class for analysis.

## What's Changed

Pin this action to `3a6e4f36d54875166c832bf54ccc24525a7a704e`, the commit of this tag. It calls `Costroid/costroid/action` at commit `9ba3c01397f5dbf33f9a87a3c9619e7453d32d55`, Costroid's [`v1.0.0-alpha.76`](https://github.com/Costroid/costroid/releases/tag/v1.0.0-alpha.76), whose release notes list what changed.

The README's report job, calling this action at that commit:

```yaml
report:
  needs: review
  if: always() && github.event_name == 'pull_request'
  runs-on: ubuntu-24.04
  timeout-minutes: 5
  permissions:
    checks: write
    contents: read
    pull-requests: write
  steps:
    - uses: Costroid/costroid-action@3a6e4f36d54875166c832bf54ccc24525a7a704e # v1.0.0-alpha.76
      with:
        stage: report
        agent-result: ${{ needs.review.result }}
```

