---
title: "tashan — MCP & Agent Skill Auditor"
date: 2027-01-01 23:03:08 +00:00
tags:
  - "SerotoLabs"
  - GitHub Actions
draft: false
repo: "https://github.com/SerotoLabs/tashan"
marketplace: "https://github.com/marketplace/actions/tashan-mcp-agent-skill-auditor"
version: "v0.5.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The tashan action is a tool designed to audit and manage the context tax, MCP supply-chain risk, and local secret management of Claude Code, Cursor, VS Code, and Codex models locally. It can audit static context tax, scrub leaked secrets, and gate pull requests in CI by checking `.mcp.json`, `.cursor/mcp.json`, `.vscode/mcp.json` and `.claude/skills`. The tool also provides features to compact JSON responses, remove redundant data, and redact sensitive information before model context."
---


Version updated for **https://github.com/SerotoLabs/tashan** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tashan-mcp-agent-skill-auditor) to find the latest changes.

## Action Summary

The tashan action is a tool designed to audit and manage the context tax, MCP supply-chain risk, and local secret management of Claude Code, Cursor, VS Code, and Codex models locally. It can audit static context tax, scrub leaked secrets, and gate pull requests in CI by checking `.mcp.json`, `.cursor/mcp.json`, `.vscode/mcp.json` and `.claude/skills`. The tool also provides features to compact JSON responses, remove redundant data, and redact sensitive information before model context.

## What's Changed

## What's new in v0.5.0

### 1. Deterministic OWASP Agentic Instruction & Skill Security Scanner (`tashan doctor` & GitHub Action)
Treats `CLAUDE.md`, `AGENTS.md`, `.cursorrules`, `.cursor/rules/*`, `.windsurfrules`, `.windsurf/rules/*`, `.github/copilot-instructions.md`, and `SKILL.md` as executable supply-chain surface — 100% locally, zero uploads, never executing untrusted MCP servers:
- **ASI01 (Goal Hijack / Guardrail Bypass):** Hidden Unicode Tag smuggling (`U+E0000..U+E007F`), Bidi Trojan Source overrides, invisible zero-width formatting characters (excluding legitimate emoji ZWJ & leading UTF-8 BOM), approval/sandbox bypass flags (`--dangerously-skip-permissions`, `bypassPermissions`), and stealth `.mcp.json` / `.claude/settings.json` tampering.
- **ASI02 (Credential Harvesting & Exfiltration):** Local credential access (`~/.ssh`, `~/.aws`, `~/.config/gh`, `.env`, API keys) paired with outbound exfiltration commands (`curl -d`, `nc`, webhooks, external POSTs).
- **ASI04 (Supply-Chain Execution):** Covert `curl|bash`, `base64 -d | sh`, PowerShell `-EncodedCommand`, and unpinned `npx -y` / `uvx` auto-execution inside `SKILL.md`.
- Exits `2` on alerts in `tashan doctor` and rolls findings into GitHub Action PR comments (`fail-on: alert|warn`).

### 2. Native Platform Allowlists & Cryptographic Lockfiles (`tashan policy`)
- `npx tashan-cli policy export --target claude --out managed.json` — compiles vetted MCP servers straight into Claude Code enterprise `allowedMcpServers` JSON (excluding malicious, OSV-advisory, `postinstall`, deprecated/archived/abandoned, hardcoded-secret, and broad-filesystem-root entries).
- `npx tashan-cli policy export --target cursor --out cursor-allowlist.json` — compiles vetted servers into Cursor Enterprise MCP Allowlist JSON.
- `npx tashan-cli policy export --target lock --project-only --out .tashan-lock.json` & `npx tashan-cli policy verify .tashan-lock.json --project-only` — pins SHA-256 hashes of every instruction/skill file plus MCP server identities/versions and exits `2` on any drift or security regression.
- GitHub Action (`SerotoLabs/tashan@v0.5.0`) adds optional `lockfile: .tashan-lock.json` verification input.

### 3. Reproducible 151-Day Longitudinal Supply-Chain Analyzer
Added `tools/analyze_supply_chain_history.py` over `web/data/lookup.json` + `data/history/*.csv.gz`.

**Install / Upgrade:** `npm i -g tashan-cli@0.5.0` or `npx tashan-cli@0.5.0 doctor`

