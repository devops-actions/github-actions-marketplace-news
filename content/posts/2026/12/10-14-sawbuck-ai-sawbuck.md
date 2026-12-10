---
title: Sawbuck debt gate
date: 2026-12-10 14:53:44 +00:00
tags:
  - sawbuck-ai
  - GitHub Actions
draft: false
repo: https://github.com/sawbuck-ai/sawbuck
marketplace: https://github.com/marketplace/actions/sawbuck-debt-gate
version: v0.2.19
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Sawbuck is a GitHub Action that helps developers ensure their code changes do not unintentionally introduce regressions or modify protected areas. It provides a tool to automatically re-run tests and checks if a change comes from the source alone, keeping track of what git has discarded and generating written rules based on agent instructions.
---


Version updated for **https://github.com/sawbuck-ai/sawbuck** to version **v0.2.19**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sawbuck-debt-gate) to find the latest changes.

## Action Summary

Sawbuck is a GitHub Action that helps developers ensure their code changes do not unintentionally introduce regressions or modify protected areas. It provides a tool to automatically re-run tests and checks if a change comes from the source alone, keeping track of what git has discarded and generating written rules based on agent instructions.

## What's Changed

- **A protected file that stays changed is said once, in one short line:** `Sawbuck: 1 protected file still changed:
  .github/workflows/ci.yml (sawbuck status).` It was about 690 characters, once in each session. Now it is said once
  for the change, in whichever Claude Code session ends a turn first, and again only if the change changes. A change
  still standing when you upgrade is said once more. `sawbuck status` lists it while it stands, with its rule, whether
  the shared branch has it, and what ends it: the file back as it was (for a commit, git revert). A reason does not.
  Cursor and GitHub Copilot show you no line, so a turn ending there does not count as telling you; a Codex session's
  line counts only for that session.
- **A session that began after a protected change was flagged is not sent back for it:** it cannot have made it. A
  session that was running when it was flagged is still sent back once. When a session began is read from Claude
  Code's own transcript; with none to read, no session is spared. Cursor and GitHub Copilot show you no line, so there
  it is still sent back.
- **An agent sent back for a change it did not make is asked to tell you so in one line.**
- **Reading Sawbuck's own installed code no longer asks you.** Running its end-of-turn check by hand still does.
- **One vocabulary:** a passing check says "passed", not "held", and a command that waits for your yes is one Sawbuck
  "asks you first" about. Config keys (`holds.*`), commands, and the values in `check --json` and `.sawbuck` are
  unchanged.

