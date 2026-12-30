---
title: Culprit SQL CI
date: 2026-12-30 09:13:52 +00:00
tags:
  - culpritsql
  - GitHub Actions
draft: false
repo: https://github.com/culpritsql/culprit-ci
marketplace: https://github.com/marketplace/actions/culprit-sql-ci
version: v0.5.48
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Culprit SQL CI is a GitHub Action that automates various SQL-related tasks, including linting migrations and queries, comparing execution plans before and after changes, generating SARIF 2.1.0 annotations inline in PRs, and posting sticky PR comments with detailed reports. It helps catch common issues like lock-amplifying migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production.
---


Version updated for **https://github.com/culpritsql/culprit-ci** to version **v0.5.48**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/culprit-sql-ci) to find the latest changes.

## Action Summary

Culprit SQL CI is a GitHub Action that automates various SQL-related tasks, including linting migrations and queries, comparing execution plans before and after changes, generating SARIF 2.1.0 annotations inline in PRs, and posting sticky PR comments with detailed reports. It helps catch common issues like lock-amplifying migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production.

## What's Changed

Install or run from npm:

```sh
npx @culpritsql/ci@0.5.48 --help
```

Or use in GitHub Actions:

```yaml
- uses: culpritsql/culprit-ci@v0.5.48
```

- npm registry: https://www.npmjs.com/package/@culpritsql/ci/v/0.5.48
- Offline tarball: `culpritsql-ci-0.5.48.tgz` (attached below with `SHA256SUMS.txt`)


**Full Changelog**: https://github.com/culpritsql/culprit-ci/compare/v0.5.47...v0.5.48
