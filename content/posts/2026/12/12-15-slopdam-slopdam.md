---
title: slopdam
date: 2026-12-12 15:00:37 +00:00
tags:
  - slopdam
  - GitHub Actions
draft: false
repo: https://github.com/slopdam/slopdam
marketplace: https://github.com/marketplace/actions/slopdam
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `slopdam` is an AI trace removal tool that cleans log messages and console output by removing traces of coding tools like em dashes, emoji, separator lines, markdown bold, curly quotes, and invisible characters. It provides two profiles: `reader` for human-readable text and `dev` for tool-friendly text, allowing a logger to send different text types depending on the context. The action detects and fixes traces in log calls before they are committed, ensuring cleaner logs and more readable code.
---


Version updated for **https://github.com/slopdam/slopdam** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slopdam) to find the latest changes.

## Action Summary

`slopdam` is an AI trace removal tool that cleans log messages and console output by removing traces of coding tools like em dashes, emoji, separator lines, markdown bold, curly quotes, and invisible characters. It provides two profiles: `reader` for human-readable text and `dev` for tool-friendly text, allowing a logger to send different text types depending on the context. The action detects and fixes traces in log calls before they are committed, ensuring cleaner logs and more readable code.

## What's Changed

- Merge pull request #95 from slopdam/chore/release-1.1.0 (1df4974)
- Release 1.1.0 and @slopdam/core 0.8.0: slopdam for agents (7f6bb50)
- Merge pull request #94 from slopdam/feat/r1x-chatter-v3 (66ee094)
- chatter tagger reads the message of structured lines; v3 not released (roadmap 1.4) (1d5a85d)
- chatter-tagger v3: handwritten sets 8 and 9, written before training (15b24e1)
- Merge pull request #93 from slopdam/feat/r13-report (b084a07)
- slopdam report: traces per 1,000 lines (roadmap 1.3) (d93beb3)
- Merge pull request #92 from slopdam/feat/r12-fix-verify (b5cb8f9)
- slopdam fix --verify: a fix may only change string literals (roadmap 1.2) (6e6bdea)
- Merge pull request #91 from slopdam/feat/r11-stream (c4f831c)
