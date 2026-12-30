---
title: Novitora Convert
date: 2026-12-30 17:58:10 +00:00
tags:
  - novitora
  - GitHub Actions
draft: false
repo: https://github.com/novitora/novitora-convert-action
marketplace: https://github.com/marketplace/actions/novitora-convert
version: v1.3.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Novitora Convert action automates file conversion tasks using the Novitora API. It allows users to convert, compress, merge, split, and edit files in a GitHub Actions workflow. The action supports various tools like PDF compression, image resizing, subtitle addition, and watermarking, with options for customizing these processes. Users can specify which files to process and the desired output format, while also managing API keys securely as repository secrets. By caching results, it ensures that only changed files are processed, optimizing efficiency and reducing unnecessary runs.
---


Version updated for **https://github.com/novitora/novitora-convert-action** to version **v1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/novitora-convert) to find the latest changes.

## Action Summary

The Novitora Convert action automates file conversion tasks using the Novitora API. It allows users to convert, compress, merge, split, and edit files in a GitHub Actions workflow. The action supports various tools like PDF compression, image resizing, subtitle addition, and watermarking, with options for customizing these processes. Users can specify which files to process and the desired output format, while also managing API keys securely as repository secrets. By caching results, it ensures that only changed files are processed, optimizing efficiency and reducing unnecessary runs.

## What's Changed

## A request says how the calls before it ended

- **What it says:** whether the last starts, uploads, waits and downloads of the same step went well, were refused, ran
  out of time, broke off, came damaged or were stopped, how long they took, and the id of our answer. A second try says
  that it is one. So we see when a version of the action fails for its users, also where the request did not reach us.
- **What is not in it:** file names, addresses, texts, keys, and the names of repositories and workflows. It goes to the
  API alone, with a request that the action makes anyway.
- **To switch off how the calls before ended:** `env: { NOVITORA_TELEMETRY: 0 }` at the step. The README lists all that a request tells.

## Command line 1.7.0

Bundles [`novitora`](https://github.com/novitora/novitora-cli) 1.7.0 (with `@novitora/sdk` 1.9.0 inside).

## [1.3.0](https://github.com/novitora/novitora-convert-action/compare/v1.2.0...v1.3.0) (2026-12-30)

### Features

* say with a request how the calls before it ended, and take command line 1.7.0 ([#18](https://github.com/novitora/novitora-convert-action/pull/18)) ([1967610](https://github.com/novitora/novitora-convert-action/commit/196761027d8b374ba8d93ea4b7fa9c07d0589a0a))

