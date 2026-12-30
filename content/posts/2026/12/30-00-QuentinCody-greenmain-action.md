---
title: GreenMain Mutation Testing
date: 2026-12-30 00:35:05 +00:00
tags:
  - QuentinCody
  - GitHub Actions
draft: false
repo: https://github.com/QuentinCody/greenmain-action
marketplace: https://github.com/marketplace/actions/greenmain-mutation-testing
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GreenMain GitHub Action automates the identification and documentation of surviving mutations in pull requests, helping to catch bugs that pass 100% of unit tests. It runs the `greenmain@0.3.1` tool directly within GitHub Actions runners to evaluate code changes for potential issues before merging. The action provides a summary of surviving logic mutations and a link to a public test integrity scorecard on GreenMain's website.
---


Version updated for **https://github.com/QuentinCody/greenmain-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/greenmain-mutation-testing) to find the latest changes.

## Action Summary

The GreenMain GitHub Action automates the identification and documentation of surviving mutations in pull requests, helping to catch bugs that pass 100% of unit tests. It runs the `greenmain@0.3.1` tool directly within GitHub Actions runners to evaluate code changes for potential issues before merging. The action provides a summary of surviving logic mutations and a link to a public test integrity scorecard on GreenMain's website.

## What's Changed

## GreenMain Mutation Testing GitHub Action (`v1.0.0`)

Catch behavioral logic changes in pull requests that pass 100% of your unit tests across **TypeScript, JavaScript, Python, Go, and Rust** — running `greenmain@0.3.1` locally inside your GitHub Actions runner (`$0`, zero API keys, `contents: read` only).

### Usage

```yaml
- uses: actions/checkout@v4
- uses: QuentinCody/greenmain-action@v1
```

### Highlights
- Pins SHA-256-verified **`greenmain@0.3.1`** (`Node.js >= 18`, zero npm lifecycle install scripts).
- Preserves your repository's existing Node.js / Python toolchain while checking pull request diffs (`--changed --base origin/<base>`).
- Writes surviving `file:line` diffs and a ready-to-paste **Coding-Agent Fix Block** directly to `$GITHUB_STEP_SUMMARY`.
- Emits `survivors` count and public `scorecard-url` (`https://runner.greenmain.dev/scorecard/<owner>/<repo>`).
