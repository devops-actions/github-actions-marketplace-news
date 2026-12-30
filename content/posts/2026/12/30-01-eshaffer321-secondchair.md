---
title: secondchair PR Review Router
date: 2026-12-30 01:24:31 +00:00
tags:
  - eshaffer321
  - GitHub Actions
draft: false
repo: https://github.com/eshaffer321/secondchair
marketplace: https://github.com/marketplace/actions/secondchair-pr-review-router
version: v0.6.1
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action, `secondchair`, automates local AI review CLIs and GitHub PR review bots by implementing a quota-aware failover router and deterministic config compiler. It ensures that only one active reviewer is active per commit, resolves silent stalls and hidden rate limits, and prevents overlapping bot noise. The action supports multiple AI vendors through `.secondchair.toml` configuration and compiles them deterministically from SHA-256 verification.
---


Version updated for **https://github.com/eshaffer321/secondchair** to version **v0.6.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/secondchair-pr-review-router) to find the latest changes.

## Action Summary

This GitHub Action, `secondchair`, automates local AI review CLIs and GitHub PR review bots by implementing a quota-aware failover router and deterministic config compiler. It ensures that only one active reviewer is active per commit, resolves silent stalls and hidden rate limits, and prevents overlapping bot noise. The action supports multiple AI vendors through `.secondchair.toml` configuration and compiles them deterministically from SHA-256 verification.

## What's Changed

## What's Changed
* chore(ci): bump dogfood secondchair action to v0.6.0 by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/85
* fix(pr/cubic): classify cubic trial review limit reply comment and capture PR #84 fixture by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/88
* chore(release): prepare v0.6.1 by @eshaffer321 in https://github.com/eshaffer321/secondchair/pull/89


**Full Changelog**: https://github.com/eshaffer321/secondchair/compare/v0.6.0...v0.6.1
