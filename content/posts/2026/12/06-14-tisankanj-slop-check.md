---
title: slop-check
date: 2026-12-06 14:36:42 +00:00
tags:
  - tisankanj
  - GitHub Actions
draft: false
repo: https://github.com/tisankanj/slop-check
marketplace: https://github.com/marketplace/actions/slop-check
version: v1.2.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  slop-check is a free, zero-dependency linter that identifies AI-generated code leftovers in git diffs. It reads only the lines added by changes and flags them with reasons, assigning each change a slop score. The tool can be used as a command line tool or integrated into GitHub Actions for continuous integration.
---


Version updated for **https://github.com/tisankanj/slop-check** to version **v1.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slop-check) to find the latest changes.

## Action Summary

slop-check is a free, zero-dependency linter that identifies AI-generated code leftovers in git diffs. It reads only the lines added by changes and flags them with reasons, assigning each change a slop score. The tool can be used as a command line tool or integrated into GitHub Actions for continuous integration.

## What's Changed

```bash
npx @tisankan/slop-check@1.2.0
```

## New

- **pre-commit support.** Add slop-check to `.pre-commit-config.yaml` with `rev: v1.2.0`. See the README. (#20, by @Prakash-codeMaker)

## Fixes

- The Action finds its own comment on pull requests with more than 100 comments, following GitHub's real page links. (#6, by @flipcyde101)
- The Action only updates a marked comment that it wrote, so a person who quotes the report is never overwritten. (#19, by @flipcyde101)
- Every GitHub API call from the Action has a ten-second timeout, so a stalled request cannot hold the job open. (#18, by @kr-subh)
- An unexpected crash now exits with code 2 and keeps its stack trace, so it can no longer look like a score above `--max-score`. (#17, by @haseemajaz)

## Upgrading

No breaking changes. Workflows on `tisankanj/slop-check@v1` get this release automatically.

## Thanks

Thank you to @flipcyde101, @haseemajaz, @kr-subh and @Prakash-codeMaker. Nearly every change in this release came from contributors.

