---
title: OpenCode Review Threads
date: 2027-01-01 17:06:49 +00:00
tags:
  - tonythethompson
  - GitHub Actions
draft: false
repo: https://github.com/tonythethompson/opencode-review-threads
marketplace: https://github.com/marketplace/actions/opencode-review-threads
version: v1.8.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The opencode-review-threads GitHub Action automates the integration of the OpenCode AI model into GitHub Actions workflows. It supports structured reviews, incremental re-reviews after bot reviews, and robust error handling with retry mechanisms. Key features include:
  
  1. **Model Probing**: Allows users to select models based on availability across various providers, enhancing flexibility in choosing the best model for tasks.
  2. **Incremental Reviews**: Diffs only from a submitted bot review's head commit to avoid re-raising findings on unchanged code.
  3. **Verified Install**: Ensures the OpenCode release asset's sha256 digest is checked before extraction, maintaining agent reliability.
  4. **Deadline and Retries**: Anchors the agent budget to job start and retries once within the same budget if a run fails.
  5. **Comment Leak Guard**: Prevents comments from leaking path tokens like `@/` or `/tmp/`, ensuring security in review threads.
  6. **Setup Commands Input**: Allows caller-supplied shell commands after checkout for setting up the agent's toolchain.
  
  The action is designed to be used by developers who want to integrate OpenCode into their GitHub workflows for automated code analysis and review, enhancing collaboration and efficiency.
---


Version updated for **https://github.com/tonythethompson/opencode-review-threads** to version **v1.8.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/opencode-review-threads) to find the latest changes.

## Action Summary

The opencode-review-threads GitHub Action automates the integration of the OpenCode AI model into GitHub Actions workflows. It supports structured reviews, incremental re-reviews after bot reviews, and robust error handling with retry mechanisms. Key features include:

1. **Model Probing**: Allows users to select models based on availability across various providers, enhancing flexibility in choosing the best model for tasks.
2. **Incremental Reviews**: Diffs only from a submitted bot review's head commit to avoid re-raising findings on unchanged code.
3. **Verified Install**: Ensures the OpenCode release asset's sha256 digest is checked before extraction, maintaining agent reliability.
4. **Deadline and Retries**: Anchors the agent budget to job start and retries once within the same budget if a run fails.
5. **Comment Leak Guard**: Prevents comments from leaking path tokens like `@/` or `/tmp/`, ensuring security in review threads.
6. **Setup Commands Input**: Allows caller-supplied shell commands after checkout for setting up the agent's toolchain.

The action is designed to be used by developers who want to integrate OpenCode into their GitHub workflows for automated code analysis and review, enhancing collaboration and efficiency.

## What's Changed

## Added
- **Synthetic provider.** Chain entries use `synthetic:<model>` and require `SYNTHETIC_API_KEY`. The model id keeps its own colons, so `synthetic:syn:large:text` selects `synthetic/syn:large:text`.
- `syn:large:text` and `syn:small:vision` are registered with their context and output limits and text+image input.
- Both reusable workflows (`opencode-bot.yml`, `opencode-review.yml`) declare and pass `SYNTHETIC_API_KEY`.

## Known issue
- Six Console-Fireworks bats cases in `tests/test-probe-model.bats` fail on `main`. They read `.opencode/opencode.jsonc`, which was deleted in 1a3cd45. This release does not change that.

Pin with the full commit SHA: `c51f4080007b6f1f93be2db5084838f7ef8a291d`.
