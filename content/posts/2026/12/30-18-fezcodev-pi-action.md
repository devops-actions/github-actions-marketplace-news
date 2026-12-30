---
title: Pi Agent Runner
date: 2026-12-30 18:30:53 +00:00
tags:
  - fezcodev
  - GitHub Actions
draft: false
repo: https://github.com/fezcodev/pi-action
marketplace: https://github.com/marketplace/actions/pi-agent-runner
version: v1.7.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action runs the Pi coding agent headlessly using a CLIProxyAPI gateway to automate code reviews on pull requests. It uploads a full JSONL session transcript and handles models in a skill-driven manner, with deterministic review posting based on commit content and previous reviews. The action is designed for same-repo PRs only, ensuring trust and security by not exposing secrets or tokens during execution.
---


Version updated for **https://github.com/fezcodev/pi-action** to version **v1.7.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pi-agent-runner) to find the latest changes.

## Action Summary

This GitHub Action runs the Pi coding agent headlessly using a CLIProxyAPI gateway to automate code reviews on pull requests. It uploads a full JSONL session transcript and handles models in a skill-driven manner, with deterministic review posting based on commit content and previous reviews. The action is designed for same-repo PRs only, ensuring trust and security by not exposing secrets or tokens during execution.

## What's Changed

## What's Changed
* A finding that an agent leaves alone needs one plain comment; the second look goes by @hank-warren in https://github.com/fezcodev/pi-action/pull/27


**Full Changelog**: https://github.com/fezcodev/pi-action/compare/v1.6.1...v1.7.0
