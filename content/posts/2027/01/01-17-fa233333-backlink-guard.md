---
title: BacklinkGuard Link Checker
date: 2027-01-01 17:44:18 +00:00
tags:
  - fa233333
  - GitHub Actions
draft: false
repo: https://github.com/fa233333/backlink-guard
marketplace: https://github.com/marketplace/actions/backlinkguard-link-checker
version: v0.1.5
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  BacklinkGuard is a GitHub Action that checks broken links in documentation guides, issues, pull requests, and comments against two static builds to ensure changes do not break existing links. It provides detailed reports of which pages or anchors have disappeared and where links came from, helping developers maintain consistent references across documentation.
---


Version updated for **https://github.com/fa233333/backlink-guard** to version **v0.1.5**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/backlinkguard-link-checker) to find the latest changes.

## Action Summary

BacklinkGuard is a GitHub Action that checks broken links in documentation guides, issues, pull requests, and comments against two static builds to ensure changes do not break existing links. It provides detailed reports of which pages or anchors have disappeared and where links came from, helping developers maintain consistent references across documentation.

## What's Changed

This release brings the maintained collector, resolver, report, and failure-policy improvements into one version.

## Snapshot and report reliability

- Preserve the previous snapshot when an uncheckpointed GitHub collection fails, including failed and rate-limited requests. Publish a replacement only after successful collection or a deliberate record limit.
- Validate checkpoint identity and existing snapshot records before resuming. Prevent concurrent collectors from overwriting shared output or checkpoint files.
- Remove credentials and query strings from reported target, redirect, and JSONL source URLs.
- Protect overlapping input and report files and keep generated reports from counting themselves as Markdown sources.

## Link resolution

- Report malformed redirect paths and fragments as `unknown` while continuing other checks and writing reports.
- Preserve decoded paths, site prefixes, HTML redirect bases, and explicit fragment changes. Conflicting decoded redirect keys remain `unknown`.
- Recognize the browser's `#top` fallback and the element anchor in links such as `#linux:~:text=Linux`. Text highlighting is not verified offline; text fragments without a usable fallback anchor stay `unknown`.
- Improve Markdown source locations and replacement suggestions without applying changes to other websites or repositories.

## Optional failure policies and coverage

- Combine `new`, `new-unknown`, `unknown`, and `empty` in CLI and Action `fail-on` inputs.
- Set `max-unknown-ratio` to fail only when the unknown reference ratio exceeds a configured value.
- Inspect the additive report scope, per-source coverage counts, and active policy results.
- Use `backlink-guard --version`, `npm run version:check`, and `npm run version:sync` to keep package and installation references aligned. Version synchronization supports LF and CRLF lockfiles.

## Compatibility

Checks and the demo remain offline. Existing configurations keep working; without a failure policy the check reports only, and `--fail-on new` continues to fail only on new failures. Reports retain schema version 1. The Marketplace Action name remains `BacklinkGuard Link Checker`, with read-only workflow permissions.

Node.js 22 or newer is required. CI covers Node.js 22 and 24; the composite Action runs Node.js 24.

Use `uses: fa233333/backlink-guard@v0.1.5` or run `npx --yes github:fa233333/backlink-guard#v0.1.5`.
