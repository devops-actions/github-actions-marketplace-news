---
title: Bellpull
date: 2026-12-31 18:34:13 +00:00
tags:
  - Void1-1
  - GitHub Actions
draft: false
repo: https://github.com/Void1-1/bellpull
marketplace: https://github.com/marketplace/actions/bellpull
version: v1.0.2
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  Bellpull is a GitHub Action that monitors pull requests and issues to ensure they meet certain standards. It checks for missing required information in issue templates, unverified commits, large diffs, binary files, new dependencies, credentials, brand-new accounts, workflow changes, executable scripts, `curl | sh`, invisible characters, and more. The action provides comments with specific instructions and labels, helps maintain pull requests by keeping them up to date, restarts timed out CI jobs, and supports commands from the author or maintainer.
---


Version updated for **https://github.com/Void1-1/bellpull** to version **v1.0.2**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bellpull) to find the latest changes.

## Action Summary

Bellpull is a GitHub Action that monitors pull requests and issues to ensure they meet certain standards. It checks for missing required information in issue templates, unverified commits, large diffs, binary files, new dependencies, credentials, brand-new accounts, workflow changes, executable scripts, `curl | sh`, invisible characters, and more. The action provides comments with specific instructions and labels, helps maintain pull requests by keeping them up to date, restarts timed out CI jobs, and supports commands from the author or maintainer.

## What's Changed

Bellpull can now keep pull requests up to date, and tells authors when theirs has conflicts.

- **Automatic updates**: write `/bellpull automate-updates` on a pull request, and Bellpull merges its base branch in whenever that moves. `/bellpull stop-updates` ends it. This is off until you add the `update` job, because it can write to your code. [How to set it up](https://github.com/Void1-1/bellpull/blob/v1.0.2/docs/updates.md)
- **Conflict comments**: authors are told once when their pull request gets conflicts. Drafts and bots are skipped. This is on by default, and `conflicts: false` in your settings turns it off.
- **Complete descriptions are no longer reported as incomplete**: text under a subheading now counts for the required section above it, and a `<!--` in one field of an issue no longer hides the fields after it.
- **README**: explains the Actions policy that a public repository may need before GitHub lets Bellpull check pull requests.

With `@v1`, you get this without changing anything, and conflicts are looked for once a day. To have that happen as soon as your main branch changes, copy the `push` parts from [workflow.yml](https://github.com/Void1-1/bellpull/blob/v1.0.2/templates/workflow.yml). If you pinned `v1.0.1`, change it to `v1.0.2`.

**All changes**: https://github.com/Void1-1/bellpull/compare/v1.0.1...v1.0.2

