---
title: Sealit Check
date: 2027-01-01 17:45:04 +00:00
tags:
  - fmatar
  - GitHub Actions
draft: false
repo: https://github.com/fmatar/sealit-action
marketplace: https://github.com/marketplace/actions/sealit-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **The Sealit Check GitHub Action automates AI testing to detect when an AI-powered code agent is faking its tests by identifying mutants that survive all assertions on changed lines. It runs `sealit check` and provides a single sticky PR comment with surviving mutants, without requiring repository configuration.**
---


Version updated for **https://github.com/fmatar/sealit-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sealit-check) to find the latest changes.

## Action Summary

**The Sealit Check GitHub Action automates AI testing to detect when an AI-powered code agent is faking its tests by identifying mutants that survive all assertions on changed lines. It runs `sealit check` and provides a single sticky PR comment with surviving mutants, without requiring repository configuration.**

## What's Changed

Initial v1.0.0 release of **Sealit Check** (`fmatar/sealit-action@v1`), powered by [`@sealit/cli@0.3.0`](https://www.npmjs.com/package/@sealit/cli).

### Highlights
- **Zero repository config**: mutates only lines changed in a pull request across JS/TS, Python, Go, Rust, and Java.
- **Single sticky PR comment + `$GITHUB_STEP_SUMMARY`**: updates in place without comment spam and falls back cleanly on read-only external fork PRs.
- **Hardened execution**: installs `@sealit/cli@0.3.0` in an isolated temp directory with `--ignore-scripts` and scrubbed `GITHUB_TOKEN` / `NPM_CONFIG_*` child environment variables.
