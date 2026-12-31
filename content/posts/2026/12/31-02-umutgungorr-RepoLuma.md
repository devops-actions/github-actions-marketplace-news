---
title: RepoLuma npm Lockfile Review
date: 2026-12-31 02:49:58 +00:00
tags:
  - umutgungorr
  - GitHub Actions
draft: false
repo: https://github.com/umutgungorr/RepoLuma
marketplace: https://github.com/marketplace/actions/repoluma-npm-lockfile-review
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  RepoLuma is a tool that scans folders and ZIPs for install scripts and possible secrets without executing them, helping developers identify security risks and potential unauthorized access points before running code. It detects network requests, environment variables, and executable commands within the codebase to prevent leaks or unauthorized operations.
---


Version updated for **https://github.com/umutgungorr/RepoLuma** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repoluma-npm-lockfile-review) to find the latest changes.

## Action Summary

RepoLuma is a tool that scans folders and ZIPs for install scripts and possible secrets without executing them, helping developers identify security risks and potential unauthorized access points before running code. It detects network requests, environment variables, and executable commands within the codebase to prevent leaks or unauthorized operations.

## What's Changed

## Compare npm lockfiles in pull requests

RepoLuma now reports added or changed dependencies with an install script recorded in the npm lockfile. The Actions summary shows package paths, versions and change types. It reads Git blobs without installing dependencies or executing the project.

- [Copy the GitHub Actions workflow](https://github.com/umutgungorr/RepoLuma/blob/main/examples/npm-lockfile-review.yml)
- [Read setup and limitations](https://github.com/umutgungorr/RepoLuma/blob/main/examples/npm-lockfile-review.md)

The CLI also supports local comparisons with `node cli.cjs lock-diff before.json after.json --json`. Use a dash for a missing snapshot.

