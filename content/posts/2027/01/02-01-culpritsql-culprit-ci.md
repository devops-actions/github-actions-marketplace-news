---
title: "Culprit SQL CI"
date: 2027-01-02 01:27:45 +00:00
tags:
  - "culpritsql"
  - GitHub Actions
draft: false
repo: "https://github.com/culpritsql/culprit-ci"
marketplace: "https://github.com/marketplace/actions/culprit-sql-ci"
version: "v0.5.50"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "Culprit SQL CI automates the linting and regression testing of PostgreSQL migrations. It prevents SQL migration linter errors, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses zero same-file false positives to ensure only relevant DDL alarms are raised. It also provides local WebAssembly execution plan gates for accurate comparison and one-click redacted diff links for client-side SARIF inline annotations in GitHub PRs."
---


Version updated for **https://github.com/culpritsql/culprit-ci** to version **v0.5.50**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/culprit-sql-ci) to find the latest changes.

## Action Summary

Culprit SQL CI automates the linting and regression testing of PostgreSQL migrations. It prevents SQL migration linter errors, unindexed foreign keys, non-sargable queries, and execution plan regressions before they reach production. The action uses zero same-file false positives to ensure only relevant DDL alarms are raised. It also provides local WebAssembly execution plan gates for accurate comparison and one-click redacted diff links for client-side SARIF inline annotations in GitHub PRs.

## What's Changed

Install or run from npm:

```sh
npx @culpritsql/ci@0.5.50 --help
```

Or use in GitHub Actions:

```yaml
- uses: culpritsql/culprit-ci@v0.5.50
```

- npm registry: https://www.npmjs.com/package/@culpritsql/ci/v/0.5.50
- Offline tarball: `culpritsql-ci-0.5.50.tgz` (attached below with `SHA256SUMS.txt`)


**Full Changelog**: https://github.com/culpritsql/culprit-ci/compare/v0.5.49...v0.5.50
