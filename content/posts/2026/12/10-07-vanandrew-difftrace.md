---
title: difftrace
date: 2026-12-10 07:06:35 +00:00
tags:
  - vanandrew
  - GitHub Actions
draft: false
repo: https://github.com/vanandrew/difftrace
marketplace: https://github.com/marketplace/actions/difftrace
version: v1.6.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  difftrace is a GitHub Action that automatically detects which workspace packages are affected by changes, ensuring CI tests only the necessary packages. It reads the uv dependency graph from `uv.lock` and maps changed files to their corresponding packages, then determines all packages that depend on those changes. This helps in optimizing CI processes by focusing only on relevant package builds and deployments.
---


Version updated for **https://github.com/vanandrew/difftrace** to version **v1.6.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/difftrace) to find the latest changes.

## Action Summary

difftrace is a GitHub Action that automatically detects which workspace packages are affected by changes, ensuring CI tests only the necessary packages. It reads the uv dependency graph from `uv.lock` and maps changed files to their corresponding packages, then determines all packages that depend on those changes. This helps in optimizing CI processes by focusing only on relevant package builds and deployments.

## What's Changed

Fixes cases where difftrace reported too few packages, or none. These come from Copilot's review of #17.

## Fixes

- **Force-push in the action.** When a push rewound a branch and the old tip was still in the clone (kept by a tag or another branch), the action diffed against it and tested nothing. It now falls back, and on the default branch it tests every package.
- **Lock symlink pointed at a different file.** This is now caught under whatever name the lock was given (`--lock-file custom.lock`), with or without `--lock-scope`. It is also caught when the new target is outside the repository. Both cases report every package.
- **Dependencies through third-party packages.** A member that uses `requests`, which uses a local `urllib3`, is now affected by a change to `urllib3`.
- **Workspaces sharing one lock through symlinks.** Both workspaces are kept; before, the second was dropped as a duplicate.
- **`--lock-scope`, root dev dependency removed.** When the root drops a dev dependency that a member still uses, every package is tested instead of none.
- **Packages required by root tooling.** When the root's tooling depends on a member, that member's own dependencies stay scoped to it and no longer test every package.

See #18 for details.

## What's Changed
* fix: address Copilot review follow-ups from #17 by @vanandrew in https://github.com/vanandrew/difftrace/pull/18
* docs: pin action examples to v1.6.1 by @vanandrew in https://github.com/vanandrew/difftrace/pull/19

**Full Changelog**: https://github.com/vanandrew/difftrace/compare/v1.6.0...v1.6.1

