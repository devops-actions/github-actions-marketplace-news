---
title: rimpatch
date: 2026-12-31 03:12:32 +00:00
tags:
  - Booyaka101
  - GitHub Actions
draft: false
repo: https://github.com/Booyaka101/rimpatch
marketplace: https://github.com/marketplace/actions/rimpatch
version: v2.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:** Rimpatch is a Rust-based tool that automates the process of identifying RimWorld PatchOperations that no longer resolve after renaming or moving Defs. It checks every operation against the assembled Def tree without launching the game, providing detailed diagnostics and logging to help users identify missing or mismatched operations.
---


Version updated for **https://github.com/Booyaka101/rimpatch** to version **v2.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rimpatch) to find the latest changes.

## Action Summary

**Summary:** Rimpatch is a Rust-based tool that automates the process of identifying RimWorld PatchOperations that no longer resolve after renaming or moving Defs. It checks every operation against the assembled Def tree without launching the game, providing detailed diagnostics and logging to help users identify missing or mismatched operations.

## What's Changed

### Added

- Version-scoped `About.xml` resolution for `<modDependenciesByVersion>`, `<loadAfterByVersion>`, `<forceLoadAfterByVersion>`, `<loadBeforeByVersion>`, and `<forceLoadBeforeByVersion>` matching RimWorld's `Verse.ModMetaData` precedence: an explicit `<vX.Y>` block (including an empty `<v1.6 />`) overrides the corresponding unversioned tag for that version.
- `<alternativePackageIds>` support on `<modDependencies>` entries so alternate or forked package IDs satisfy missing-dependency checks, link load-order edges, and resolve in `--repo` sibling discovery.

### Fixed

- Stopped globbing `<modDependenciesByVersion>/*/li` across every game version, which pulled obsolete legacy dependencies (such as 1.4/1.5 `HugsLib`) into 1.6 and 1.7 checks.
- Read `ModsConfig.xml` before `--repo` sibling resolution so the detected game version drives both sibling dependency lookup and load-order resolution.

**Full Changelog**: https://github.com/Booyaka101/rimpatch/compare/v2.0.0...v2.1.0

