---
title: GreenAxis Human-AI Energy Label
date: 2026-12-31 01:50:43 +00:00
tags:
  - greenaxis-ai
  - GitHub Actions
draft: false
repo: https://github.com/greenaxis-ai/ga-energy-label
marketplace: https://github.com/marketplace/actions/greenaxis-human-ai-energy-label
version: v0.3.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `ga-energy-label`, automates the process of generating and inserting human-AI collaboration energy labels into documentation files and chat transcripts. It uses local tools without relying on external dependencies or network calls, making it suitable for a wide range of environments. The action supports different sticker sizes (dot, micro, stamp, card) for various deliverables and provides real-time session telemetry in the Claude Code editor.
---


Version updated for **https://github.com/greenaxis-ai/ga-energy-label** to version **v0.3.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/greenaxis-human-ai-energy-label) to find the latest changes.

## Action Summary

This GitHub Action, `ga-energy-label`, automates the process of generating and inserting human-AI collaboration energy labels into documentation files and chat transcripts. It uses local tools without relying on external dependencies or network calls, making it suitable for a wide range of environments. The action supports different sticker sizes (dot, micro, stamp, card) for various deliverables and provides real-time session telemetry in the Claude Code editor.

## What's Changed

## [0.3.4] - 2026-12-30

### Fixed
- **Stamped Markdown now verifies**: a freshly stamped file passes `verify` with its own receipt, and re-stamping unchanged text keeps the same receipt. Any edit to the document text still fails. The text shown inside the footer block is not covered by the receipt.
- **No content loss on re-stamp**: documents that mention the start marker in their own text no longer lose paragraphs when stamped again.
- **Input files are never overwritten by a sticker**: if the sticker path points at the document or the human-notes file, the command stops with an error before writing.
- A purity score of 0% now shows as 0% on the slide stamp (it showed 18%).
- `ga-energy-label --help` no longer crashes.

### Added
- Default `--lang auto`: stickers, HUD, CLI, and MCP output follow the document language.
- Official Cursor plugin and marketplace manifests, plus a root `.mcp.json`.

### Changed
- Refined tier names and removed Chinese text from English stickers.
- Dot-strip stickers show the purity percentage and shorten long Chinese titles.

### Upgrade note
Markdown files stamped with an earlier version need to be stamped once more before `verify` can pass. Save the new full receipt from `--json`.

