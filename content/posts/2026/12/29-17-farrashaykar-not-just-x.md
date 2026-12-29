---
title: not-just-x check
date: 2026-12-29 17:17:28 +00:00
tags:
  - farrashaykar
  - GitHub Actions
draft: false
repo: https://github.com/farrashaykar/not-just-x
marketplace: https://github.com/marketplace/actions/not-just-x-check
version: v0.20.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  not-just-x is a GitHub Action that automatically rewrites text to sound more human-like, replacing common machine-generated phrases and improving readability. It supports multiple languages (English, Indonesian, Chinese), works on various types of content, and uses plain Markdown references and small Node scripts for simplicity. The action integrates with Claude Code models and other agents without any dependencies.
---


Version updated for **https://github.com/farrashaykar/not-just-x** to version **v0.20.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/not-just-x-check) to find the latest changes.

## Action Summary

not-just-x is a GitHub Action that automatically rewrites text to sound more human-like, replacing common machine-generated phrases and improving readability. It supports multiple languages (English, Indonesian, Chinese), works on various types of content, and uses plain Markdown references and small Node scripts for simplicity. The action integrates with Claude Code models and other agents without any dependencies.

## What's Changed

## not-just-x 0.20.1

- Added the Korean (ko) beta plan and deferred language queue (French #1, Brazilian Portuguese #2, Korean) to `docs/ROADMAP.md`, `CONTRIBUTING.md` and the rule-proposal template.
- Practice-verdict refinements: one connector per sentence (split `but ... so ...` chains), leave plain wording alone, do not add framing phrases the draft lacks, keep Indonesian academic hedges and idiom (`dalam penelitian ini`, `disarankan`, `tidak menunjukkan hubungan`), preserve profile warmth and replace clunky job clauses, and cut sales-hook caption lines when the text reads like an ad.
- README version lint now accepts the dynamic GitHub latest-release badge; CI stays green on Linux (Node 20, 22, 26) and Windows (Node 24), with macOS on manual dispatch.
- Tests: 242 pass.

