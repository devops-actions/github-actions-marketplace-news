---
title: ScopeDB Actions
date: 2026-12-08 14:41:08 +00:00
tags:
  - scopedb
  - GitHub Actions
draft: false
repo: https://github.com/scopedb/scopedb-actions
marketplace: https://github.com/marketplace/actions/scopedb-actions
version: v1.0.1
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `scopedb/scopedb-actions@v1` installs the ScopeDB CLI on Linux, macOS, and Windows runners with AMD64 or ARM64 processors. It uses the job's GitHub OpenID Connect (OIDC) token to authenticate ScopeDB data commands against a specified workspace. The action can install only the CLI, pin an exact version, or follow a minor release using semver ranges.
---


Version updated for **https://github.com/scopedb/scopedb-actions** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/scopedb-actions) to find the latest changes.

## Action Summary

The GitHub Action `scopedb/scopedb-actions@v1` installs the ScopeDB CLI on Linux, macOS, and Windows runners with AMD64 or ARM64 processors. It uses the job's GitHub OpenID Connect (OIDC) token to authenticate ScopeDB data commands against a specified workspace. The action can install only the CLI, pin an exact version, or follow a minor release using semver ranges.

## What's Changed

Release `v1.0.1` of `scopedb/scopedb-actions` (`ScopeDB Actions`).

## Changes

- Renamed action metadata (`name: "ScopeDB Actions"`), package metadata, HTTP `User-Agent`, temp directory prefixes, and bundle to match `scopedb/scopedb-actions`.
- Updated `README.md` examples (`scopedb/scopedb-actions@v1`, `actions/checkout@v7`) and removed the legacy migration section.
- Upgraded CI workflow actions (`actions/checkout@v7`, `actions/setup-node@v7`).

