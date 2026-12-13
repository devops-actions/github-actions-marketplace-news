---
title: Sawbuck debt gate
date: 2026-12-13 14:58:47 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is a GitHub Action that automatically checks each change made by an agent in a git repository, ensuring that all changes are valid and prevent regressions. It helps developers maintain the quality of their code by verifying that every change maintains the functionality of existing features and protects critical files and configurations. Sawbuck also writes written rules based on its findings, making it easier for developers to understand and enforce the coding standards and constraints in their projects.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that automatically checks each change made by an agent in a git repository, ensuring that all changes are valid and prevent regressions. It helps developers maintain the quality of their code by verifying that every change maintains the functionality of existing features and protects critical files and configurations. Sawbuck also writes written rules based on its findings, making it easier for developers to understand and enforce the coding standards and constraints in their projects.

## What's Changed

- **`sawbuck init --merge`** lets pull requests merge on their own once CI and Sawbuck pass. Through gh, with `--yes`:
  - it turns on auto-merge, and a merged branch is deleted;
  - the default branch needs a pull request, a code owner's review, the CI checks recent pull requests all passed,
    and Sawbuck's (its workflow must be here); where CI exists and none has passed it yet, nothing is set;
  - where there is no CODEOWNERS, one names you for what judges;
  - the contract's workflow rule lets its known-safe edits through.
  It never makes a branch's protection weaker, and sets it before anything else, so where GitHub refuses it nothing
  else changes. `--dry-run` lists it first. An agent running it is asked about first.
- **Known-safe edits of a workflow** (engine 0.8.26): a timeout, a name, a runner, the same allowlisted action pinned by
  a full commit, and edits that only make CI stricter pass on their own where the contract's rule says `knownSafe`.
  Anything else to what judges still needs you, and the report says why.
- **Your reason, drafted for you.** An agent leaves a drafted reason with `sawbuck check --draft "<words>"`. In your
  own terminal, `sawbuck check --allow` with no words shows it on a line you can edit, and Enter sends it as your
  reason. Anywhere else `--allow` still needs your words. The record says the reason began as a draft.

