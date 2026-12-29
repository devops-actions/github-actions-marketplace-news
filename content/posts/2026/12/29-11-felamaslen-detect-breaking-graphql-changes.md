---
title: Detect Breaking GraphQL Changes
date: 2026-12-29 11:51:43 +00:00
tags:
  - felamaslen
  - GitHub Actions
draft: false
repo: https://github.com/felamaslen/detect-breaking-graphql-changes
marketplace: https://github.com/marketplace/actions/detect-breaking-graphql-changes
version: v0.0.3
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action detects breaking changes in a GraphQL schema by comparing two versions of the schema file. It automates the process of identifying changes that might affect client applications, helping maintain backward compatibility and ensuring that any new features do not break existing functionality. The action is useful for monitoring and managing changes to GraphQL schemas within pull requests.
---


Version updated for **https://github.com/felamaslen/detect-breaking-graphql-changes** to version **v0.0.3**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/detect-breaking-graphql-changes) to find the latest changes.

## Action Summary

This GitHub Action detects breaking changes in a GraphQL schema by comparing two versions of the schema file. It automates the process of identifying changes that might affect client applications, helping maintain backward compatibility and ensuring that any new features do not break existing functionality. The action is useful for monitoring and managing changes to GraphQL schemas within pull requests.

## What's Changed

- feat: build on commit (fb9e3bf)
- fix: built changes (5a8a20c)
- feat: accept non-breaking renames of type <-> interface (7737a46)
- fix: build dist (726595a)
- fix(lint): add --no-errors-on-unmatched option (a173f66)
- docs: set github token in readme (c9eb5da)
- test(detectBreakingChanges): more accurate test of multiple expected breaking changes (574c954)
- feat(detectBreakingChanges): do not report loc when type is removed from schema (26427f9)
- feat(detectBreakingChanges): put annotation on loc of parent type (in new schema) when a field is removed (271ca57)
- feat: lint-staged (f9c2d97)
