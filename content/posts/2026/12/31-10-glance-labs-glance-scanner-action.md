---
title: Glance Scanner
date: 2026-12-31 10:21:43 +00:00
tags:
  - glance-labs
  - GitHub Actions
draft: false
repo: https://github.com/glance-labs/glance-scanner-action
marketplace: https://github.com/marketplace/actions/glance-scanner
version: v3.0.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  This GitHub Action automates the scanning of repository agent surfaces using glance-scanner. It checks skills, MCP configurations, hooks, and instruction files without examining source code or dependencies. By default, it runs glance-scanner in the repository root with a balanced policy, producing a text report that fails steps on high or critical findings. The action provides options for uploading the scan results to GitHub Code Scanning, specifying strict policies, generating JSON reports as artifacts, handling pull requests from untrusted contributors, and scanning subdirectories or monorepos.
---


Version updated for **https://github.com/glance-labs/glance-scanner-action** to version **v3.0.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/glance-scanner) to find the latest changes.

## Action Summary

This GitHub Action automates the scanning of repository agent surfaces using glance-scanner. It checks skills, MCP configurations, hooks, and instruction files without examining source code or dependencies. By default, it runs glance-scanner in the repository root with a balanced policy, producing a text report that fails steps on high or critical findings. The action provides options for uploading the scan results to GitHub Code Scanning, specifying strict policies, generating JSON reports as artifacts, handling pull requests from untrusted contributors, and scanning subdirectories or monorepos.

## What's Changed

## Breaking

v3 installs glance-scanner 5.

- **`.glance/baseline.yml` entries take `rule` in place of `category`.** An entry with `category` fails the step with exit code 2. Many ids are new too, so rewrite each entry with the `rule` and `id` that `--json` prints.
- **A link or `@path` import that leads out of `dir` makes the scan incomplete, exit code 2.** Set `dir` to a folder that holds both ends, or add `extra-args: --follow-outside-symlinks`.
- **New rules can report findings that v2 did not**, such as text that tells the agent to change its own config.
- **JSON reports:** the list `contexts` replaces `context`, and `category` has new values.
- **Code scanning:** six rule ids are retired. GitHub closes their alerts and opens new ones, and a dismissal does not carry over.

See [Upgrading from v2](https://github.com/glance-labs/glance-scanner-action/blob/v3.0.0/README.md#upgrading-from-v2) in the README. Callers on `@v2` are not affected.

_— Claude Code, on [@omesser](https://github.com/omesser)'s behalf._


## What's Changed
* feat!: Run scan on glance-scanner 5, which refuses category in baselines by @omesser in https://github.com/glance-labs/glance-scanner-action/pull/15


**Full Changelog**: https://github.com/glance-labs/glance-scanner-action/compare/v2.1.0...v3.0.0
