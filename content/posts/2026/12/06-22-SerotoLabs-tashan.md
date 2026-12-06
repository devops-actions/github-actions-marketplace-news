---
title: tashan — MCP & Agent Skill Auditor
date: 2026-12-06 22:46:50 +00:00
tags:
  - SerotoLabs
  - GitHub Actions
draft: false
repo: https://github.com/SerotoLabs/tashan
marketplace: https://github.com/marketplace/actions/tashan-mcp-agent-skill-auditor
version: v0.4.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the auditing and management of local Microsoft Copilot (MCP) servers and their configurations. It checks for token overhead, audit static context tax, scrub leaked secrets, and gate pull requests in CI pipelines. The tool provides a CLI interface to perform these tasks without requiring any account setup or configuration.
---


Version updated for **https://github.com/SerotoLabs/tashan** to version **v0.4.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tashan-mcp-agent-skill-auditor) to find the latest changes.

## Action Summary

This GitHub Action automates the auditing and management of local Microsoft Copilot (MCP) servers and their configurations. It checks for token overhead, audit static context tax, scrub leaked secrets, and gate pull requests in CI pipelines. The tool provides a CLI interface to perform these tasks without requiring any account setup or configuration.

## What's Changed

Local steward for Claude Code, Cursor, VS Code and Codex (`tashan-cli@0.4.1`, zero account, zero config uploads).

### Highlights
- **Static context-tax audit in `tashan doctor`:** Measures exact `o200k_base` startup tokens and line counts across `CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.cursor/rules/*`, `.github/copilot-instructions.md` and `SKILL.md`, flagging always-loaded files > 200 lines or > 4,000 tokens. Works even in repos with 0 MCP servers configured.
- **One-command MCP guard (`tashan guard --apply`):** Wraps local stdio MCP servers with always-free local secret redaction (`--redact`) and deterministic JSON compaction (`--prune`, `--table`, `--spill`), backed up as `*.tashan.bak` and reversible via `--restore --apply`.
- **5-line GitHub Actions PR auditor:** Add `uses: SerotoLabs/tashan@v0.4.1` (or `@main`) to audit `.mcp.json`, `.cursor/mcp.json`, `.vscode/mcp.json` and `.claude/skills` on every pull request.
- **CLI reliability fixes:** Accurate project `.mcp.json` inventory counts in `doctor`, clearer unrated-package notes on deprecated/archived servers, and runner-aware `guard` hints (`npm i -g tashan-cli` for ~100ms proxy startup).

### Install
```sh
npx tashan-cli@latest doctor
npm i -g tashan-cli && tashan guard --apply
```

