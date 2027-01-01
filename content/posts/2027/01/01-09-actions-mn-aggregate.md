---
title: metanorma-aggregate
date: 2027-01-01 09:34:11 +00:00
tags:
  - actions-mn
  - GitHub Actions
draft: false
repo: https://github.com/actions-mn/aggregate
marketplace: https://github.com/marketplace/actions/metanorma-aggregate
version: v1.0.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  The `actions-mn/aggregate` GitHub Action automates the aggregation of released Metanorma documents from multiple GitHub repositories based on specified channel-based filtering. It helps in managing and organizing metanorma content by fetching, parsing, filtering, deduping, and routing the extracted document files to a structured directory. The action supports caching for incremental builds, allowing faster processing of changes and reducing redundant operations.
---


Version updated for **https://github.com/actions-mn/aggregate** to version **v1.0.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/metanorma-aggregate) to find the latest changes.

## Action Summary

The `actions-mn/aggregate` GitHub Action automates the aggregation of released Metanorma documents from multiple GitHub repositories based on specified channel-based filtering. It helps in managing and organizing metanorma content by fetching, parsing, filtering, deduping, and routing the extracted document files to a structured directory. The action supports caching for incremental builds, allowing faster processing of changes and reducing redundant operations.

## What's Changed

## actions-mn/aggregate v1.0.0

First stable release of the Metanorma document aggregation action.

### Features
- Channel-based filtering (public/standards, members/internal-review, etc.)
- Auto-discovery via GitHub topics or explicit repo lists
- Early repo filtering via .metanorma/channels.yml manifest
- ETag-based caching for incremental runs
- Content-hash dedup to skip unchanged releases
- Delta state management with stale file cleanup
- Flat, by-doctype, or by-format file routing
- JSON and JSONL index generation
- Structured error reporting with per-repo statistics
- Backward compatible with pre-channel releases

### Usage
```yaml
- uses: actions-mn/aggregate@v1
  with:
    organizations: CalConnect
    topic: metanorma-release
    channels: 'public/standards'
    output-dir: _site/cc
    cache-dir: .cache/aggregate
    token: ${{ secrets.GITHUB_TOKEN }}
```
