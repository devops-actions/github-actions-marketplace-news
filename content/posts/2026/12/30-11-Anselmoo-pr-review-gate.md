---
title: PR Review Gate
date: 2026-12-30 11:08:22 +00:00
tags:
  - Anselmoo
  - GitHub Actions
draft: false
repo: https://github.com/Anselmoo/pr-review-gate
marketplace: https://github.com/marketplace/actions/pr-review-gate
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates a review process using Claude, a large language model from Anthropic. It reviews pull requests to ensure they meet specified criteria and merges them if approved. The action supports different models and settings for cost control and author skipping, providing an efficient way to manage code reviews in repositories.
---


Version updated for **https://github.com/Anselmoo/pr-review-gate** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pr-review-gate) to find the latest changes.

## Action Summary

This GitHub Action automates a review process using Claude, a large language model from Anthropic. It reviews pull requests to ensure they meet specified criteria and merges them if approved. The action supports different models and settings for cost control and author skipping, providing an efficient way to manage code reviews in repositories.

## What's Changed

- A pull request is reviewed once, when it is ready. A push starts no paid review. Tick "Run the review again" in the comment for another one
- A changed review workflow is a red flag and no longer blocks the merge
- Pull requests of `skip_authors` pass again after every push, without a model call

If you copied `review.yml`, copy its `on` and `if` sections again to get the first change.
