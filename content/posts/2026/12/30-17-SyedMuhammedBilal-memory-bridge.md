---
title: Memory Bridge Lint
date: 2026-12-30 17:46:42 +00:00
tags:
  - SyedMuhammedBilal
  - GitHub Actions
draft: false
repo: https://github.com/SyedMuhammedBilal/memory-bridge
marketplace: https://github.com/marketplace/actions/memory-bridge-lint
version: v0.3.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `memory-bridge` is an open-source agent skill and CLI tool that allows users to convert, compare, sync, and lint memory files between various agents (Claude Code, Cursor, Codex, GitHub Copilot, Windsurf, Cline / Roo Code, OpenClaw, Mem0, Grok Bot / BOS) into a common format (`schemaVersion: "1.0"`). It maintains dates, categories, and provenance while preserving original content, supports dry runs, and provides linting to catch undated or stale facts. The tool is useful for migrating agent memories across different platforms without losing information.
---


Version updated for **https://github.com/SyedMuhammedBilal/memory-bridge** to version **v0.3.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/memory-bridge-lint) to find the latest changes.

## Action Summary

`memory-bridge` is an open-source agent skill and CLI tool that allows users to convert, compare, sync, and lint memory files between various agents (Claude Code, Cursor, Codex, GitHub Copilot, Windsurf, Cline / Roo Code, OpenClaw, Mem0, Grok Bot / BOS) into a common format (`schemaVersion: "1.0"`). It maintains dates, categories, and provenance while preserving original content, supports dry runs, and provides linting to catch undated or stale facts. The tool is useful for migrating agent memories across different platforms without losing information.

## What's Changed

- Added the new memory-bridge logo to the GitHub README and npm package page
- Scoped lint duplicate detection to a single adapter so rules intentionally synced across tools (e.g. Cursor + Claude Code) no longer trigger false duplicate warnings
