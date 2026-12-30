---
title: Culprit SQL CI
date: 2026-12-29 23:43:03 +00:00
tags:
  - culpritsql
  - GitHub Actions
draft: false
repo: https://github.com/culpritsql/culprit-ci
marketplace: https://github.com/marketplace/actions/culprit-sql-ci
version: v0.5.47
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Culprit SQL CI is a GitHub Action that lints SQL migration files, checks for execution plan regressions, and reports issues via inline SARIF annotations. It ensures zero false positives by tracking DDL changes and uses local execution plan parsing to compare baseline vs candidate plans.**
---


Version updated for **https://github.com/culpritsql/culprit-ci** to version **v0.5.47**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/culprit-sql-ci) to find the latest changes.

## Action Summary

**Culprit SQL CI is a GitHub Action that lints SQL migration files, checks for execution plan regressions, and reports issues via inline SARIF annotations. It ensures zero false positives by tracking DDL changes and uses local execution plan parsing to compare baseline vs candidate plans.**

## What's Changed

Install or run from npm:

```sh
npx @culpritsql/ci@0.5.47 --help
```

Or use in GitHub Actions:

```yaml
- uses: culpritsql/culprit-ci@v0.5.47
```

- npm registry: https://www.npmjs.com/package/@culpritsql/ci/v/0.5.47
- Offline tarball: `culpritsql-ci-0.5.47.tgz` (attached below with `SHA256SUMS.txt`)


**Full Changelog**: https://github.com/culpritsql/culprit-ci/compare/v0.5.46...v0.5.47
