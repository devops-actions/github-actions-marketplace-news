---
title: "Culprit SQL CI"
date: 2027-01-02 09:57:29 +00:00
tags:
  - "culpritsql"
  - GitHub Actions
draft: false
repo: "https://github.com/culpritsql/culprit-ci"
marketplace: "https://github.com/marketplace/actions/culprit-sql-ci"
version: "v0.5.51"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action automates the linting and validation of SQL migrations, execution plans, and query performance in PostgreSQL databases. It helps catch common issues like lock-amplifying migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses a zero same-file false positive strategy to avoid blocking DDL alarms on new empty tables and leverages local WebAssembly execution plans for accurate comparison of database query executions. It generates client-side SARIF 2.1.0 annotations for inline PR diff comments and maintains a sticky Pull Request summary comment."
---


Version updated for **https://github.com/culpritsql/culprit-ci** to version **v0.5.51**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/culprit-sql-ci) to find the latest changes.

## Action Summary

This GitHub Action automates the linting and validation of SQL migrations, execution plans, and query performance in PostgreSQL databases. It helps catch common issues like lock-amplifying migrations, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses a zero same-file false positive strategy to avoid blocking DDL alarms on new empty tables and leverages local WebAssembly execution plans for accurate comparison of database query executions. It generates client-side SARIF 2.1.0 annotations for inline PR diff comments and maintains a sticky Pull Request summary comment.

## What's Changed

Install or run from npm:

```sh
npx @culpritsql/ci@0.5.51 --help
```

Or use in GitHub Actions:

```yaml
- uses: culpritsql/culprit-ci@v0.5.51
```

- npm registry: https://www.npmjs.com/package/@culpritsql/ci/v/0.5.51
- Offline tarball: `culpritsql-ci-0.5.51.tgz` (attached below with `SHA256SUMS.txt`)


**Full Changelog**: https://github.com/culpritsql/culprit-ci/compare/v0.5.50...v0.5.51
