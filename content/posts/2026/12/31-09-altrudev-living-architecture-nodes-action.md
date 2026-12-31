---
title: Living Architecture Nodes Check
date: 2026-12-31 09:44:31 +00:00
tags:
  - altrudev
  - GitHub Actions
draft: false
repo: https://github.com/altrudev/living-architecture-nodes-action
marketplace: https://github.com/marketplace/actions/living-architecture-nodes-check
version: v0.1.4
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  Living Architecture Nodes Action is a free GitHub Action that checks repository-local architecture memory, producing CI-friendly diagnostics for humans and AI-assisted development workflows. It verifies required architecture files, identifies missing `.node.md` companions for source modules, detects orphan node files, and flags changed source files whose matching node memories were not updated. The action provides heuristic CI signals without semantic architecture verdicts and is free of telemetry or paid capabilities.
---


Version updated for **https://github.com/altrudev/living-architecture-nodes-action** to version **v0.1.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/living-architecture-nodes-check) to find the latest changes.

## Action Summary

Living Architecture Nodes Action is a free GitHub Action that checks repository-local architecture memory, producing CI-friendly diagnostics for humans and AI-assisted development workflows. It verifies required architecture files, identifies missing `.node.md` companions for source modules, detects orphan node files, and flags changed source files whose matching node memories were not updated. The action provides heuristic CI signals without semantic architecture verdicts and is free of telemetry or paid capabilities.

## What's Changed

The check for stale nodes no longer reports 0 when it could not look.

**You may see new warnings or failures after updating.** If your workflow checks out without earlier commits, add this:

```yaml
- uses: actions/checkout@v4
  with:
    fetch-depth: 0
```

### Fixed

- A checkout without earlier commits now gives a warning, and fails under `fail_on: dirty-nodes` or `warnings`. It used to report 100/100.
- Changed files are found when `workspace` is a folder inside the repository, and when file names have accents or other special characters. Both were missed.
- A push with several commits is compared from the commit before the push, not only its last commit.
- A misspelled `fail_on`, `mode`, `changed_only` or `write_summary` stops the run. A misspelled `fail_on` used to fall back to `missing-required`.
- `fail_on: dirty-nodes` with `changed_only: false` is refused, because the check would be off.

### New

- Output `dirty_check`: `checked`, `unknown` or `off`. `dirty_node_count` is empty when nothing was counted.
- The scanner is tested against the public protocol's conformance cases.

`v0` and `v0.1` point to this release.


