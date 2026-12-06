---
title: slopdam
date: 2026-12-06 06:33:44 +00:00
tags:
  - slopdam
  - GitHub Actions
draft: false
repo: https://github.com/slopdam/slopdam
marketplace: https://github.com/marketplace/actions/slopdam
version: v1.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `slopdam` is an AI trace dam designed to clean log messages and console output by removing elements like em dashes, decorative emoji, separator lines, markdown bold, curly quotes, invisible characters, and Korean-specific characters. It provides two profiles: `reader` for human readability and `dev` for tooling needs. The action cleans logs as they are written and can be configured to send different text types to the console or a file simultaneously. Additionally, it preserves the structure of JSON lines and logfmt while fixing traces in source code before they are committed.
---


Version updated for **https://github.com/slopdam/slopdam** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slopdam) to find the latest changes.

## Action Summary

`slopdam` is an AI trace dam designed to clean log messages and console output by removing elements like em dashes, decorative emoji, separator lines, markdown bold, curly quotes, invisible characters, and Korean-specific characters. It provides two profiles: `reader` for human readability and `dev` for tooling needs. The action cleans logs as they are written and can be configured to send different text types to the console or a file simultaneously. Additionally, it preserves the structure of JSON lines and logfmt while fixing traces in source code before they are committed.

## What's Changed

- Merge pull request #83 from slopdam/chore/release-1.0.0 (7a33a6e)
- Release 1.0.0: the first stable release, spec version 1 frozen (925af06)
- Merge pull request #82 from slopdam/feat/r10-spec-freeze (767feb9)
- Freeze spec version 1 from 1.0.0 and check it in CI (roadmap 1.0, step 4) (9468cc4)
- Merge pull request #81 from slopdam/feat/r10-docs-site (cddaec2)
- Add a documentation site with a rule reference generated from the spec (roadmap 1.0, step 3) (e8b54f3)
- Merge pull request #80 from slopdam/feat/r10-port-conformance (36c88b3)
- Check every port against the full conformance suite in CI (roadmap 1.0, step 2) (2cee208)
- Merge pull request #79 from slopdam/feat/r10-emoji-data (4f5f80c)
- Generate the emoji ranges from Unicode emoji-data.txt (roadmap 1.0, step 1) (0c44e36)
