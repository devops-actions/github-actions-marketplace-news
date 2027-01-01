---
title: suite-gate
date: 2027-01-01 10:23:01 +00:00
tags:
  - jacob-adm
  - GitHub Actions
draft: false
repo: https://github.com/jacob-adm/suite-gate
marketplace: https://github.com/marketplace/actions/suite-gate
version: v0.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The suite-gate GitHub Action automates security checks on code changes using six command-line tools: git-surface, trust-path, release-drift, git-overlap, pr-merge-audit, and glassbox. It outputs a consistent JSON format for findings from each tool, allows for a branch gate decision based on fixed rules from a versioned file, and provides an MCP (Mergability Check Platform) server to run the tools and read results. This ensures faster and more comprehensive code review by focusing on the critical checks that impact CI, dependencies, and trust boundaries across multiple branches.
---


Version updated for **https://github.com/jacob-adm/suite-gate** to version **v0.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/suite-gate) to find the latest changes.

## Action Summary

The suite-gate GitHub Action automates security checks on code changes using six command-line tools: git-surface, trust-path, release-drift, git-overlap, pr-merge-audit, and glassbox. It outputs a consistent JSON format for findings from each tool, allows for a branch gate decision based on fixed rules from a versioned file, and provides an MCP (Mergability Check Platform) server to run the tools and read results. This ensures faster and more comprehensive code review by focusing on the critical checks that impact CI, dependencies, and trust boundaries across multiple branches.

## What's Changed

```sh
pip install --upgrade 'suite-gate[all]'
```

## Changed

The Action and the `all` extra install [trust-path 0.17.0](https://github.com/jacob-adm/trust-path/releases/tag/v0.17.0), which rates AI agents in workflows by who can start them. This covers a path from untrusted input through an agent to a secret, a write permission, an OIDC token or the agent itself:

- **Only users with write access can start the agent:** trust-path's finding now warns. Before, it failed.
- **Anyone can start it, or bots are let in** (`allowed_bots`, `allow-bots`, `allow-bot-users`): it fails.
- **New:** a change that only lets bots start an agent that was already there now fails. Before, trust-path did not report it.

Paths to an environment or to the default token permissions warn, as before.

## What changes for you

- A branch that adds an agent workflow can still fail, because git-surface also checks it, for example for a secret it adds.
- The built-in rules files are unchanged, still version 2. The difference comes from trust-path, so upgrade it too if you install the tools yourself.
- If your workflow pins the Action to a commit, move it to this version to get these changes.

The exact wording is in [docs/gate.md](https://github.com/jacob-adm/suite-gate/blob/v0.15.0/docs/gate.md).

