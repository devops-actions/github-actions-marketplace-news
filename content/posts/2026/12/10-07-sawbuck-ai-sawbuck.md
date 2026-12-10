---
title: Sawbuck debt gate
date: 2026-12-10 07:17:00 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.2.18
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is a GitHub Action that automates test verification by comparing changes to the codebase with previous commits. It helps ensure that changes only affect what they should and prevents unintended modifications through source-only re-runs. The action keeps track of all past changes, including reverted attempts and squashed commits, ensuring transparency and auditability. With one line of command, users can verify their latest change and automatically create a written rule if it passes verification. Sawbuck also provides options for running checks on pull requests and integrates with various development environments through plugins or CLI commands.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.2.18**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that automates test verification by comparing changes to the codebase with previous commits. It helps ensure that changes only affect what they should and prevents unintended modifications through source-only re-runs. The action keeps track of all past changes, including reverted attempts and squashed commits, ensuring transparency and auditability. With one line of command, users can verify their latest change and automatically create a written rule if it passes verification. Sawbuck also provides options for running checks on pull requests and integrates with various development environments through plugins or CLI commands.

## What's Changed

- **The line that a protected path is still changed is shown once in a session,** and again if the change changes.
  It was shown at the end of every turn. `sawbuck status` now lists the protected paths that are still changed, for
  as long as they stand. The agent is still sent back once for each change.
- **A pulled change says so.** When a flagged protected file is as the shared branch has it, the agent is told that if
  a pull brought it, it is not its to undo, and you are told the agent has nothing to undo. It is still sent back
  once: nothing on the remote says who made a commit.
- **Reading Claude Code's settings inside a longer command no longer asks you.** A part of the command that names a
  hooks file must only read it. A write that names the file, through a variable, through `$_` or down a pipe, is
  still asked.
- **`holds.allow` lets a held command through by name:** `gh pr create`, `gh pr comment` or `gh issue comment`, in
  `sawbuck.config.json` or `~/.sawbuck/config.json`. A publish, a release, a merge, a review, a force push and
  `vercel --prod` stay held whatever the list says. `gh pr review` is its own hold now, so allowing comments does not
  allow an approval.
- **Your words read from your history include what you typed while the agent worked,** and leave out other sessions'
  messages, background notices and rows a hook wrote.
- **`rules --notes` and memory sharing find Claude Code's folder for a repo whose path has a dot or an underscore.**
  They looked in a folder that does not exist.
- **The engine is 0.8.25.** On Windows its commands run in Git for Windows' bash.
- **The README names Sawbuck's four parts:** memory, the check, rules and steering.

