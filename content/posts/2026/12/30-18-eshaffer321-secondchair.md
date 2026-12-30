---
title: secondchair PR Review Router
date: 2026-12-30 18:59:17 +00:00
tags:
  - eshaffer321
  - GitHub Actions
draft: false
repo: https://github.com/eshaffer321/secondchair
marketplace: https://github.com/marketplace/actions/secondchair-pr-review-router
version: v0.7.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  `secondchair` is a Rust binary tool designed to manage local AI review CLIs and automate GitHub PR reviews. It ensures that only one reviewer is active per commit, helps prevent duplicate noise from overlapping bots, and guarantees quota safety by reserving it before dispatching. The tool supports multiple AI reviewers and can handle various configuration formats, automatically syncing them into a unified `.secondchair.toml` file with SHA-256 verification.
---


Version updated for **https://github.com/eshaffer321/secondchair** to version **v0.7.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/secondchair-pr-review-router) to find the latest changes.

## Action Summary

`secondchair` is a Rust binary tool designed to manage local AI review CLIs and automate GitHub PR reviews. It ensures that only one reviewer is active per commit, helps prevent duplicate noise from overlapping bots, and guarantees quota safety by reserving it before dispatching. The tool supports multiple AI reviewers and can handle various configuration formats, automatically syncing them into a unified `.secondchair.toml` file with SHA-256 verification.

## What's Changed

## What's Changed
* chore(ci): bump dogfood secondchair action to v0.6.1 by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/91
* chore(tests): extract shared isolated run_git helper into tests/common/mod.rs by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/90
* fix(tests): use common::write_executable in tests/agy_cli.rs by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/92
* feat(local): add first-class cubic-cli adapter by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/93
* chore(release): prepare v0.7.0 by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/94


**Full Changelog**: https://github.com/eshaffer321/secondchair/compare/v0.6.1...v0.7.0
