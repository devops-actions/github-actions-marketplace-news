---
title: suite-gate
date: 2026-12-31 10:04:55 +00:00
tags:
  - jacob-adm
  - GitHub Actions
draft: false
repo: https://github.com/jacob-adm/suite-gate
marketplace: https://github.com/marketplace/actions/suite-gate
version: v0.13.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  `suite-gate` is a GitHub Action that automates and standardizes the execution of six command-line audit tools (git-surface, trust-path, release-drift, git-overlap, pr-merge-audit, glassbox) to check for code changes in branches. It provides a unified result format, a gate to evaluate the findings, and an MCP server for agents to run audits before submitting pull requests. The action ensures consistent checks across projects by enforcing fixed rules from a versioned file, promoting faster branch reviews while maintaining tool-specific audit outputs.
---


Version updated for **https://github.com/jacob-adm/suite-gate** to version **v0.13.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/suite-gate) to find the latest changes.

## Action Summary

**Summary:**

`suite-gate` is a GitHub Action that automates and standardizes the execution of six command-line audit tools (git-surface, trust-path, release-drift, git-overlap, pr-merge-audit, glassbox) to check for code changes in branches. It provides a unified result format, a gate to evaluate the findings, and an MCP server for agents to run audits before submitting pull requests. The action ensures consistent checks across projects by enforcing fixed rules from a versioned file, promoting faster branch reviews while maintaining tool-specific audit outputs.

## What's Changed

```sh
pip install --upgrade 'suite-gate[all]'
```

## New

- **Flaws inside a called action.** The Action and the `all` extra install [trust-path 0.16.0](https://github.com/jacob-adm/trust-path/releases/tag/v0.16.0), which also reads the composite actions in your own repository. The built-in rules now run trust-path when an `action.yml` changes; before, a branch that changed only an action skipped the check.
- **`fetch_actions`** on the trust-path check of a rules file: with `true`, trust-path also reads the actions of other repositories that your workflows call. It fetches them from GitHub without credentials. It is off by default, and an action that cannot be fetched is an error, never a pass. It does not work with `--forge gitea` or `--forge forgejo`.
- **`cache_mode_default`** on the same check: `read` or `write`, the cache access trust-path assumes for an untrusted run whose workflow names none. With `write` the gate also reports the paths through a shared cache.

## Changed

- Raising the version of an action (`@v1` to `@v2`) no longer reports the paths that were already there as new. If a branch has both versions, the paths through the second are reported.
- When trust-path could read the merge base only in part, the check's reason says so.

## What changes for you

- The built-in rules are now version 2. A branch that changes an `action.yml` can fail where it passed with 0.12.0.
- A rules file of your own keeps its patterns. Add `(^|/)action\.ya?ml$` to trust-path's `when_changed` to check changed actions.
- If your workflow pins the Action to a commit, move it to this version to get these changes.

The settings are described in [docs/gate.md](https://github.com/jacob-adm/suite-gate/blob/v0.13.0/docs/gate.md).

