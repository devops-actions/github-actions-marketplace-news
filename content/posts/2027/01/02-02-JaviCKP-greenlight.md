---
title: "Greenlight CI Speed & Test Integrity Gate"
date: 2027-01-02 02:36:33 +00:00
tags:
  - "JaviCKP"
  - GitHub Actions
draft: false
repo: "https://github.com/JaviCKP/greenlight"
marketplace: "https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate"
version: "v3.0.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "**greenlight (`greenlight-ci`) is a zero-dependency anti-cheat guardrail that blocks Jest -u and weakened assertions in 12ms before files are touched. It also includes a CI critical-path profiler and test-suite speed auditor. The action can be run as an instant CLI or integrated into GitHub Actions for real-time testing.**"
---


Version updated for **https://github.com/JaviCKP/greenlight** to version **v3.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate) to find the latest changes.

## Action Summary

**greenlight (`greenlight-ci`) is a zero-dependency anti-cheat guardrail that blocks Jest -u and weakened assertions in 12ms before files are touched. It also includes a CI critical-path profiler and test-suite speed auditor. The action can be run as an instant CLI or integrated into GitHub Actions for real-time testing.**

## What's Changed

## What's Changed in v3.0.1

### Anti-Cheat Guardrail & Plugin Parity
- **Claude Code plugin `PreToolUse` + `PostToolUse` parity:** `hooks/hooks.json` now registers both `PreToolUse` and `PostToolUse` matching `Edit|MultiEdit|Write|Bash`, matching `greenlight init --hooks` so blocking mode intercepts risky edits and commands before files touch disk.
- Added unit test coverage verifying both `PreToolUse` and `PostToolUse` registrations in `hooks/hooks.json`.

### Community Fixes Merged
- Keep JUnit durations when reports use XML namespaces (#113, thanks @chienniman)
- Keep non-finite JUnit times out of duration JSON (#114, thanks @chienniman)
- Suggest `bun test <changed_test_files>` for affected runs in Bun-only projects (#115, thanks @chienniman)
- Target a single Go package in `-cpuprofile`/`-memprofile` suggestions (#116, thanks @chienniman)

### Docs & Packaging Polish
- Sharpened README above-the-fold hierarchy with a single hero visual, 10-second quickstart, promoted upstream track-record proof, and GitHub Marketplace badge.
- Updated `.pre-commit-config.yaml` example to copy-pasteable `rev: v3.0.1` and aligned README hook documentation to `PreToolUse` + `PostToolUse`.
- Added AI-coding discoverability keywords (`claude-code`, `ai-agents`, `coding-agents`, `codex`, `cursor`, `guardrails`, `pre-commit`, `github-action`) in `pyproject.toml`.

### Install / Upgrade
```sh
uvx greenlight-ci .
uvx greenlight-ci init --all --block
```
