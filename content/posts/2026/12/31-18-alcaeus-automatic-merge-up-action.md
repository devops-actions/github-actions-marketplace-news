---
title: Automatic up-merge action
date: 2026-12-31 18:41:17 +00:00
tags:
  - alcaeus
  - GitHub Actions
draft: false
repo: https://github.com/alcaeus/automatic-merge-up-action
marketplace: https://github.com/marketplace/actions/automatic-up-merge-action
version: 1.2.0
dependentsNumber: "43"
actionType: Node
nodeVersion: 24
actionSummary: |
  The `Automated Merge Up Action` automates the process of merging changes from one branch to another in a Git repository. It is designed to run on every push to keep branches up-to-date, ensuring that newer versions are always included in releases. The action creates pull requests based on SemVer conventions and automatically updates existing pull requests when new commits are pushed.
---


Version updated for **https://github.com/alcaeus/automatic-merge-up-action** to version **1.2.0**.

- This action is used across all versions by **43** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/automatic-up-merge-action) to find the latest changes.

## Action Summary

The `Automated Merge Up Action` automates the process of merging changes from one branch to another in a Git repository. It is designed to run on every push to keep branches up-to-date, ensuring that newer versions are always included in releases. The action creates pull requests based on SemVer conventions and automatically updates existing pull requests when new commits are pushed.

## What's Changed

## Highlights

**One merge-up pull request per pair of branches.** A new push now updates the
open pull request instead of creating another one (#10):

- The temporary branch is fast-forwarded if it has no other commits.
- Otherwise the new commits are merged into it, so conflict resolutions and
  reviews are kept.
- If that merge conflicts, the pull request is replaced by a new one. The old
  branch is kept.

**Help with merge conflicts.**

- New outputs `targetBranch` and `hasConflicts`.
- Pull request descriptions now include instructions for AI agents.
- New example workflows resolve conflicts with Claude Code and leave the result
  for you to review.

## Upgrade notes

- **Add a `concurrency` group to your workflow**, so that two quick pushes can't
  both open a pull request:

  ```yaml
  concurrency:
    group: merge-up-${{ github.ref }}
  ```

- **The actions now run on Node 24.** Self-hosted runners need a version that
  supports it.
- Updating a pull request replaces its description, including manual edits.
- `enableAutoMerge` only applies to new pull requests. An update leaves
  auto-merge as it is, so turning it off lasts.
- `hasConflicts` needs Git 2.38 or later.
- With the default `github.token`, workflows for a new or updated pull request
  only run after somebody with write access approves them.
- After re-running an older workflow run, the description can list too few
  commits. The next push fixes it.

## What's Changed

* Update the open merge-up pull request instead of creating another in https://github.com/alcaeus/automatic-merge-up-action/pull/193
* Help AI agents resolve merge-up conflicts in https://github.com/alcaeus/automatic-merge-up-action/pull/194
* Run the actions on Node 24 in https://github.com/alcaeus/automatic-merge-up-action/pull/192
* Add AGENTS.md and complete the documentation in https://github.com/alcaeus/automatic-merge-up-action/pull/191
* Add workflow to rebuild dist on Dependabot pull requests in https://github.com/alcaeus/automatic-merge-up-action/pull/190
* Update dependencies and fix ESM/ESLint 10 breakage in https://github.com/alcaeus/automatic-merge-up-action/pull/182

**Full Changelog**: https://github.com/alcaeus/automatic-merge-up-action/compare/1.1.0...1.2.0

