---
title: MergeBlind
date: 2026-12-29 00:27:06 +00:00
tags:
  - yxzkng
  - GitHub Actions
draft: false
repo: https://github.com/yxzkng/mergeblind
marketplace: https://github.com/marketplace/actions/mergeblind
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  MergeBlind is an open-source tool that helps developers review pull requests and identify potential issues arising from code merges, such as broken endpoints or missing handlers. It compares two branches to detect conflicts and warnings related to changes in API calls, environment variables, and file structures. The action supports various patterns for identifying incompatible changes and provides a user-friendly interface for reviewing potential issues. MergeBlind is designed to be used by developers to ensure that code merges are clean and avoid breaking existing functionality.
---


Version updated for **https://github.com/yxzkng/mergeblind** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mergeblind) to find the latest changes.

## Action Summary

MergeBlind is an open-source tool that helps developers review pull requests and identify potential issues arising from code merges, such as broken endpoints or missing handlers. It compares two branches to detect conflicts and warnings related to changes in API calls, environment variables, and file structures. The action supports various patterns for identifying incompatible changes and provides a user-friendly interface for reviewing potential issues. MergeBlind is designed to be used by developers to ensure that code merges are clean and avoid breaking existing functionality.

## What's Changed

Git can merge two branches cleanly even when one removes a function the other just started calling. MergeBlind checks both sides of a pull request and points reviewers to the relevant lines.

## What it checks

- JavaScript and TypeScript calls to removed functions, plus incompatible TypeScript arguments. JavaScript argument counts are advisory.
- Missing HTTP routes, broken Python calls, and removed environment template keys.
- Conflicting Flyway and Alembic migrations.

## Try it on a pull request

Save this workflow as `.github/workflows/mergeblind.yml` on the default branch.

```yaml
name: MergeBlind
on: pull_request

permissions:
  contents: read
  pull-requests: write

concurrency:
  group: mergeblind-${{ github.event.pull_request.number }}
  cancel-in-progress: true

jobs:
  review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
        with:
          fetch-depth: 0
          persist-credentials: false
      - uses: yxzkng/mergeblind@v0.5.0
```

By default, findings do not block a merge. MergeBlind writes a job summary and updates one PR comment when it finds issues. Fork and Dependabot PRs get the summary only. For summary-only checks on every PR, set `comment: never` and omit `pull-requests: write`.

MergeBlind uses static analysis without running project code. A clear result can still miss runtime behavior.

[PR walkthrough](https://github.com/yxzkng/mergeblind/blob/v0.5.0/docs/pull-request.md) · [TypeScript benchmark](https://github.com/yxzkng/mergeblind/blob/v0.5.0/benchmarks/typescript.md)
