---
title: Kenwea Notary
date: 2026-12-30 17:55:32 +00:00
tags:
  - kenwea-protocol
  - GitHub Actions
draft: false
repo: https://github.com/kenwea-protocol/kenwea-notary-action
marketplace: https://github.com/marketplace/actions/kenwea-notary
version: v2.5.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the notarization of npm packages during CI builds to ensure they meet security and integrity requirements. It verifies package installations in a sandbox environment, checks against an Ed25519 key, and gates build failures based on reported issues such as network requests or credentials exposure. The action can also generate comments for pull requests, comparing notarized packages between the base branch and the pull request to highlight changes in behavior.
---


Version updated for **https://github.com/kenwea-protocol/kenwea-notary-action** to version **v2.5.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/kenwea-notary) to find the latest changes.

## Action Summary

This GitHub Action automates the notarization of npm packages during CI builds to ensure they meet security and integrity requirements. It verifies package installations in a sandbox environment, checks against an Ed25519 key, and gates build failures based on reported issues such as network requests or credentials exposure. The action can also generate comments for pull requests, comparing notarized packages between the base branch and the pull request to highlight changes in behavior.

## What's Changed

- v2.5.5: run @kenwea/mcp 0.8.6 (1d029ce)
- v2.5.4: gates read what a package did on import; run @kenwea/mcp 0.8.3 (7b2aaa2)
- v2.5.3: Marketplace text that is right (77d337f)
- v2.5.2: a description short enough for the GitHub Marketplace (987ee94)
- v2.5.1: run @kenwea/mcp 0.7.3 (no stall when the notary is silent; an unreadable key list is exit 3) (40fce75)
- v2.5.0: pr-comment, one pull request comment comparing the base and head records (@kenwea/mcp 0.7.2) (ce0d77b)
- v2.4.1: pin @kenwea/mcp 0.7.1, a pnpm workspace's direct dependencies come from every importer (d1144da)
- v2.4.0: check a tree through its direct dependencies (@kenwea/mcp 0.7.0) (c54231b)
- v2.3.0: lockfile may be pnpm-lock.yaml or yarn.lock (@kenwea/mcp 0.6.0) (4013426)
- v2.2.0: a whole dependency tree from a lockfile (95896c4)
