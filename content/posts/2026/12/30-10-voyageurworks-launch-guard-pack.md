---
title: launch-guard
date: 2026-12-30 10:54:00 +00:00
tags:
  - voyageurworks
  - GitHub Actions
draft: false
repo: https://github.com/voyageurworks/launch-guard-pack
marketplace: https://github.com/marketplace/actions/launch-guard
version: v0.2.7
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  launch-guard is a GitHub Action that checks for secrets and sensitive information in your private Git repository before you publish it. It helps prevent accidental publication of sensitive data, especially by AI assistants or other tools that might print secret keys. The action can be run locally with Node.js 22 or newer and does not modify the repository or push to remotes. It reports where issues are found, such as deleted lines or mismatches in private lists, without revealing any secret information.
---


Version updated for **https://github.com/voyageurworks/launch-guard-pack** to version **v0.2.7**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/launch-guard) to find the latest changes.

## Action Summary

launch-guard is a GitHub Action that checks for secrets and sensitive information in your private Git repository before you publish it. It helps prevent accidental publication of sensitive data, especially by AI assistants or other tools that might print secret keys. The action can be run locally with Node.js 22 or newer and does not modify the repository or push to remotes. It reports where issues are found, such as deleted lines or mismatches in private lists, without revealing any secret information.

## What's Changed

**Security fix: a scanned repository could run a program on your computer.** This affects 0.2.6 and earlier. If you scan repositories that other people wrote, please update.

- **Windows:** a `git.exe` or `npm.cmd` in the scanned folder ran instead of your own.
- **Every system:** a `git` in the repository's `node_modules/.bin` ran when you started the tool there with `npx`, and settings in the repository's own `.git/config` could name a program that ran during the scan.
- **`--pack` with npm 10 or older** (npm 10 comes with Node 22): a workspace's `prepare` script could run in spite of `--ignore-scripts`.
- **The remote check could overwrite a file**, through cookie settings in `.git/config`.

**Before you update: a run that used to pass can now stop with exit code 2** ("no report", never "pass"): when git refuses to read the repository, for example in a container job where another user owns it ([docs/ci.md](https://github.com/voyageurworks/launch-guard-pack/blob/v0.2.7/docs/ci.md) has the line to add), or when none of the history could be read.

**If you use the GitHub Action** with its default `version` (`0`), your next run already uses the 0.2.7 package. **Please also change your workflow to `@v0.2.7`**: older Action tags start npm inside the checked-out repository, where its `.npmrc` can decide what npm runs. If you copied the `npx` job from [docs/ci.md](https://github.com/voyageurworks/launch-guard-pack/blob/v0.2.7/docs/ci.md), copy its last line again.

**Also new**
- Secrets are now found in more places in the history: UTF-16 text, merges of three or more parents, and commits hidden by a graft or `git replace`.
- A new line, `author email in commits`, says how many email addresses are in your commits. It never prints one.
- `--pack` warns when the program itself would not ship.
- A guide: what to do when your email address or name is in public commits.

The full list is in [CHANGELOG.md](https://github.com/voyageurworks/launch-guard-pack/blob/v0.2.7/CHANGELOG.md).

Checked on commit d3d93b0 (same files as this release): Ubuntu and Windows (Node 22 and 24), macOS on Intel (Node 22 and 24), and macOS on Apple silicon (Node 24). Two more Apple silicon jobs got no Mac from GitHub and did not run. The Action was tested by running its script, not yet through a real workflow.

