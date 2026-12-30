---
title: SkillGuard Security Scan
date: 2026-12-30 00:24:29 +00:00
tags:
  - duc99nd
  - GitHub Actions
draft: false
repo: https://github.com/duc99nd/skillguard
marketplace: https://github.com/marketplace/actions/skillguard-security-scan
version: v0.1.7
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  **Fast static security scanner for AI Agent Skills (`SKILL.md`, `AGENTS.md`, `CLAUDE.md`, `.cursorrules`) and MCP server configurations (`mcp.json`). Uses linear-time pattern matching, Unicode codepoint inspection, structural analysis, and SARIF 2.1.0 output for GitHub Code Scanning. Detects invisible characters, hidden prompt injection, credential exfiltration, unsafe remote execution, MCP risks, whole skill-tree coverage, and scan integrity with zero network calls and tokens.**
---


Version updated for **https://github.com/duc99nd/skillguard** to version **v0.1.7**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillguard-security-scan) to find the latest changes.

## Action Summary

**Fast static security scanner for AI Agent Skills (`SKILL.md`, `AGENTS.md`, `CLAUDE.md`, `.cursorrules`) and MCP server configurations (`mcp.json`). Uses linear-time pattern matching, Unicode codepoint inspection, structural analysis, and SARIF 2.1.0 output for GitHub Code Scanning. Detects invisible characters, hidden prompt injection, credential exfiltration, unsafe remote execution, MCP risks, whole skill-tree coverage, and scan integrity with zero network calls and tokens.**

## What's Changed

## Before you upgrade

This version reports more, so a CI job that passed before can fail. `duc99nd/skillguard@v0` moves to it automatically.

The most common new finding is SG-032 (high) for `allowed-tools: Bash Read` in a `SKILL.md`. Unrestricted `Bash` was already reported in the comma-separated form; the space-separated form was missed. Limit the entry, for example `Bash(git:*)`, or pass `--exclude-rule SG-032`.

On six public skill repositories, findings went from 70 to 121; 38 of the new ones are SG-032.

## Security

- Reports mask recognized credentials in the snippets and messages of every rule: known token formats, values of keys such as `password` or `api-key`, `Authorization` headers and passwords in URLs. Before, a finding on a minified `.mcp.json` could print a token from the same line into the CI log. If you scan such files in public CI, check old logs and rotate any token you find.

## Detection

- SG-017: `curl ... | sudo -E bash`, `| env X=1 sh`, `| tee file | bash`, and downloads that are saved and then run.
- SG-009, SG-011, SG-012, SG-013: home directories under `/Users` and `/home`, and spellings such as `~/./.ssh/id_rsa`.
- SG-021: `rm -r -f ~` and `rm --recursive --force /`.
- SG-025: `npm exec`, `pnpm dlx`, `yarn dlx`, `bun x`, `uv tool run`, and packages named with `--package` or `--from`.
- Command names split by a line continuation.

## Fewer false alarms

- SG-014: `curl -f` with a token in a header is not an upload.
- SG-025: `npx -p pkg@1.2.3 tool` is pinned.
- SG-032: `Bash(shellcheck:*)`, `Bash(shfmt:*)` and `Bash(rmdir:*)` are not `sh` or `rm`.

## Performance

- A config with tens of thousands of servers is scanned in under a second instead of minutes.


