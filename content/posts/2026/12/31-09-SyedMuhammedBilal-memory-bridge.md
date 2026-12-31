---
title: Memory Bridge Lint
date: 2026-12-31 09:43:29 +00:00
tags:
  - SyedMuhammedBilal
  - GitHub Actions
draft: false
repo: https://github.com/SyedMuhammedBilal/memory-bridge
marketplace: https://github.com/marketplace/actions/memory-bridge-lint
version: v0.4.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `@syedbielal/membridge` is an open-source agent skill and CLI tool that allows users to convert, compare, sync, and lint memory files across various language models and tools. It preserves dates, categories, and provenance by converting them into a canonical intermediate format (`schemaVersion: "1.0"`). Users can install the skill or run the CLI via `npx @syedbielal/membridge` to perform tasks such as linting repositories, detecting memory formats, comparing memories, dry-running conversions, syncing rules, and preserving dates.
---


Version updated for **https://github.com/SyedMuhammedBilal/memory-bridge** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/memory-bridge-lint) to find the latest changes.

## Action Summary

The GitHub Action `@syedbielal/membridge` is an open-source agent skill and CLI tool that allows users to convert, compare, sync, and lint memory files across various language models and tools. It preserves dates, categories, and provenance by converting them into a canonical intermediate format (`schemaVersion: "1.0"`). Users can install the skill or run the CLI via `npx @syedbielal/membridge` to perform tasks such as linting repositories, detecting memory formats, comparing memories, dry-running conversions, syncing rules, and preserving dates.

## What's Changed

## What's New
- Added full **Google Antigravity** adapter across `detect`, `inspect`, `convert`, `diff`, `sync`, and `lint` (`.agents/rules/*.md`, legacy `.agent/rules/*.md`, `GEMINI.md`, `.agents/GEMINI.md`, `.agents/AGENTS.md`).
- Preserves all 4 Antigravity triggers (`always_on`, `model_decision`, `glob`, `manual`), dates, sections, and provenance.
- Coexists cleanly with Claude Code (`CLAUDE.md`) and Codex (root `AGENTS.md`) in the same repo.
- Hardened GitHub Actions workflows by passing lint outputs via `env:`.
