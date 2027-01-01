---
title: True Stats
date: 2027-01-01 17:09:58 +00:00
tags:
  - qmkc
  - GitHub Actions
draft: false
repo: https://github.com/qmkc/true-stats
marketplace: https://github.com/marketplace/actions/true-stats
version: v1.1.1
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, written in TypeScript, generates two SVG cards: "top languages" and "GitHub stats". It automates the process of counting organization repositories and repositories of others that a user committed to, excluding generated code. The action accepts inputs similar to `github-readme-stats-action`, allowing existing workflows to transition seamlessly with minimal changes. It runs directly on Node.js without installation or compilation, even when pinning a commit SHA.
---


Version updated for **https://github.com/qmkc/true-stats** to version **v1.1.1**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/true-stats) to find the latest changes.

## Action Summary

This GitHub Action, written in TypeScript, generates two SVG cards: "top languages" and "GitHub stats". It automates the process of counting organization repositories and repositories of others that a user committed to, excluding generated code. The action accepts inputs similar to `github-readme-stats-action`, allowing existing workflows to transition seamlessly with minimal changes. It runs directly on Node.js without installation or compilation, even when pinning a commit SHA.

## What's Changed

## Fixes

- **No card from incomplete numbers.** When the GitHub API rate limit is reached, the run now stops with an error that says when the limit resets. Before, the affected repositories were estimated and only a warning was printed.
- **Short limits are waited out.** A limit that clears within 90 seconds (for example too many requests at once) is retried up to three times.
- **Progress is kept.** What was read before the limit stays in the cache, so the next run continues from there.

The hourly limit of a personal access token is 5,000 requests. A first run with `weight=lines` uses one request per commit of yours in repositories of others; later runs only read new commits.
