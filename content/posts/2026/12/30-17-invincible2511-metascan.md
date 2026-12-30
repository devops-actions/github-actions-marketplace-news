---
title: metascan schema diff
date: 2026-12-30 17:37:28 +00:00
tags:
  - invincible2511
  - GitHub Actions
draft: false
repo: https://github.com/invincible2511/metascan
marketplace: https://github.com/marketplace/actions/metascan-schema-diff
version: v0.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The metascan GitHub Action automates the extraction and comparison of PostgreSQL, MySQL, and Kafka database schemas into JSON format to identify schema drift in CI. It provides a stable and structured way to document and track database changes, helping developers detect breaking and risky schema changes and enforce best practices. The action supports comparison of live databases with committed snapshots and allows for the approval of intended changes through a separate file.
---


Version updated for **https://github.com/invincible2511/metascan** to version **v0.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/metascan-schema-diff) to find the latest changes.

## Action Summary

The metascan GitHub Action automates the extraction and comparison of PostgreSQL, MySQL, and Kafka database schemas into JSON format to identify schema drift in CI. It provides a stable and structured way to document and track database changes, helping developers detect breaking and risky schema changes and enforce best practices. The action supports comparison of live databases with committed snapshots and allows for the approval of intended changes through a separate file.

## What's Changed

### Added

- `metascan check` compares live sources with their committed snapshots in one step, and `metascan check --update` writes the snapshots. `metascan.json` lists the sources; one file can hold several databases and Kafka clusters.
- `--base origin/main` compares with the snapshot on the target branch, so regenerating or moving the snapshot in a pull request does not hide a breaking change. It also fails when the snapshot in the branch is out of date. A weaker `metascan.json`, for example with a lower `fail_on` or without a source, gives a warning only. The GitHub Action uses it by itself in pull requests and merge queues.
- Advice in the text and Markdown reports on how to make each breaking or risky change safely, and `metascan explain` for the details of a rule.
- `--allow-template` for `check` and `diff` prints ready allow entries for the changes that fail.
- Connection errors say what to do next, and a connection string that cannot be parsed is never printed.

### Changed

- A `jdbc:` URL for PostgreSQL is refused. Before, it was ignored and metascan connected to localhost.
- The GitHub Action runs `metascan check` when `old` and `new` are left out.
- `extract` fails when a schema or database named with `--schema` does not exist. Before, it wrote a snapshot without it, which looked as if all its tables had been removed.

**Full Changelog**: https://github.com/invincible2511/metascan/compare/v0.2.0...v0.3.0

