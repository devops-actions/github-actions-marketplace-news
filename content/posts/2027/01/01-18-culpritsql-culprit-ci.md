---
title: Culprit SQL CI
date: 2027-01-01 18:46:35 +00:00
tags:
  - culpritsql
  - GitHub Actions
draft: false
repo: https://github.com/culpritsql/culprit-ci
marketplace: https://github.com/marketplace/actions/culprit-sql-ci
version: v0.5.49
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `@culpritsql/ci` automates the linting and monitoring of SQL migrations, execution plans, and queries. It helps catch lock-amplifying SQL migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses a zero-evaluation parser to identify issues in SQL migration files and provides inline SARIF annotations for GitHub PRs.
---


Version updated for **https://github.com/culpritsql/culprit-ci** to version **v0.5.49**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/culprit-sql-ci) to find the latest changes.

## Action Summary

The GitHub Action `@culpritsql/ci` automates the linting and monitoring of SQL migrations, execution plans, and queries. It helps catch lock-amplifying SQL migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses a zero-evaluation parser to identify issues in SQL migration files and provides inline SARIF annotations for GitHub PRs.

## What's Changed

Install or run from npm:

```sh
npx @culpritsql/ci@0.5.49 --help
```

Or use in GitHub Actions:

```yaml
- uses: culpritsql/culprit-ci@v0.5.49
```

- npm registry: https://www.npmjs.com/package/@culpritsql/ci/v/0.5.49
- Offline tarball: `culpritsql-ci-0.5.49.tgz` (attached below with `SHA256SUMS.txt`)


**Full Changelog**: https://github.com/culpritsql/culprit-ci/compare/v0.5.48...v0.5.49
