---
title: Revera PR Review
date: 2027-01-01 10:47:12 +00:00
tags:
  - VeraTools
  - GitHub Actions
draft: false
repo: https://github.com/VeraTools/revera
marketplace: https://github.com/marketplace/actions/revera-pr-review
version: v0.19.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Revera automates static code review of GitHub pull requests using AI models, providing detailed feedback on potential issues without executing the build process. It helps developers identify and resolve bugs or inefficiencies directly within their pull request workflows, reducing the need to manually test and debug changes before merging them into a project.
---


Version updated for **https://github.com/VeraTools/revera** to version **v0.19.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/revera-pr-review) to find the latest changes.

## Action Summary

Revera automates static code review of GitHub pull requests using AI models, providing detailed feedback on potential issues without executing the build process. It helps developers identify and resolve bugs or inefficiencies directly within their pull request workflows, reducing the need to manually test and debug changes before merging them into a project.

## What's Changed


- When a finding is resolved, Revera edits its inline comment to say so and folds the original text. The thread itself stays unresolved, and no new permission is needed.
- When a model sends several answers in one reply, Revera no longer drops all but the first. Findings are joined; conflicting verdicts are asked for again.
- Delegated reviews report worker results that were cut off and questions that were skipped, and check findings that did not fit the lead's prompt.
- Revera stops before the review when GitHub cannot say which account the token belongs to, instead of posting a second summary.
- Vera 3.2.0: C++ and Lua functions declared outside their class or table can be looked up by name, and files with the usual names for keys and credentials are no longer indexed. Repositories with C++, Lua or Luau files get one full index rebuild. See [Vera's release notes](https://github.com/VeraTools/vera/blob/master/docs/whats-new.md#v320).


### Install

- GitHub App server: `ghcr.io/veratools/revera` (amd64 and arm64), see [docs/server.md](https://github.com/VeraTools/revera/blob/main/docs/server.md).
- GitHub Action: `uses: VeraTools/revera@v0`.
- Binaries: static Linux builds for x86_64 and aarch64 below. Check them with `sha256sum -c <file>.sha256`, or install with `scripts/install-revera.sh <X.Y.Z> <dir>`.

