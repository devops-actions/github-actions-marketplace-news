---
title: repo-release-tools policy checks
date: 2026-12-31 09:58:44 +00:00
tags:
  - Anselmoo
  - GitHub Actions
draft: false
repo: https://github.com/Anselmoo/repo-release-tools
marketplace: https://github.com/marketplace/actions/repo-release-tools-policy-checks
version: v2.1.0
dependentsNumber: "8"
actionType: Composite
actionSummary: |
  `repo-release-tools` is a GitHub Action and Python package that automates release policy checks for repositories, including branch name validation, Conventional Commit subject checking, and changelog policy enforcement. It can be used to ensure that pull requests and pushes adhere to established standards in CI pipelines or locally through a CLI interface.
---


Version updated for **https://github.com/Anselmoo/repo-release-tools** to version **v2.1.0**.

- This action is used across all versions by **8** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/repo-release-tools-policy-checks) to find the latest changes.

## Action Summary

`repo-release-tools` is a GitHub Action and Python package that automates release policy checks for repositories, including branch name validation, Conventional Commit subject checking, and changelog policy enforcement. It can be used to ensure that pull requests and pushes adhere to established standards in CI pipelines or locally through a CLI interface.

## What's Changed

### Added
- **version**: add a package_lock_json version target
- **config**: add the mcp-server preset and detect an MCP server.json
- **release**: list the workflow jobs that a release starts in rrt release preflight
- **release**: report disagreeing versions, server.json fields and image labels in rrt release check and rrt doctor
- **release**: add rrt release plan and verify-dist to show and check what a tag publishes
- **publish**: require a person's approval before a snapshot becomes public
- **pins**: report a pin target that matches nothing at all
- **version**: add an mcpb_manifest version target
- **config**: add the release table for registry, package and watched workflows
- **mcp**: add rrt_release_verify and rrt_release_preflight
- **release**: add rrt release preflight
- **release**: add rrt release verify
- **bump**: follow pin_policy and add --pin-sync
- **pins**: add the pin_policy config key

### Fixed
- **mcp**: start the MCP server of the same version from the .mcpb bundle
- **publish**: apply excludes to non-ASCII file names and from subdirectories
- **publish**: refuse to publish uncommitted changes
- **publish**: honor the exclude list of a publish target
- **bump**: check the files of the base branch before the bump
- **version**: render each server.json field in its own format
- close review findings on pins, locks and image tags
- **bump**: keep the .rrt locks current across a bump
- **bump**: announce when a changelog section is generated
- **mcp**: survive a process that exits at the rrt_init_run timeout
- **pins**: replace the full pinned version including its suffix

### Changed
- **publish**: build snapshots without a checkout, so commit hooks no longer run on them

