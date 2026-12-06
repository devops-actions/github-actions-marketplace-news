---
title: mcp-scope Audit
date: 2026-12-06 22:33:39 +00:00
tags:
  - TopiTAP
  - GitHub Actions
draft: false
repo: https://github.com/TopiTAP/mcp-scope
marketplace: https://github.com/marketplace/actions/mcp-scope-audit
version: v0.5.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `mcp-scope` is a tool that helps developers inspect, lint, and audit Model Context Protocol (MCP) servers and client configurations to identify potential security vulnerabilities and optimize token usage. It provides features such as profiling context token bloat, linting MCP schemas and annotations, detecting tool poisoning and prompt injection, auditing MCP client configs, and gating CI pipelines with detailed reports.
---


Version updated for **https://github.com/TopiTAP/mcp-scope** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-scope-audit) to find the latest changes.

## Action Summary

`mcp-scope` is a tool that helps developers inspect, lint, and audit Model Context Protocol (MCP) servers and client configurations to identify potential security vulnerabilities and optimize token usage. It provides features such as profiling context token bloat, linting MCP schemas and annotations, detecting tool poisoning and prompt injection, auditing MCP client configs, and gating CI pipelines with detailed reports.

## What's Changed

## What's New in v0.5.0

`mcp-scope` can now run **as an MCP server itself**, allowing Claude Code, Claude Desktop, and Cursor to audit MCP configs, manifests, and live servers directly — still with **zero runtime dependencies**.

### Highlights
- **Built-in Stdio MCP Server Mode (`mcp-scope mcp`):**
  - Exposes 4 read-only, annotated tools: `audit_mcp_config`, `inspect_mcp_server`, `scan_mcp_manifest`, and `list_mcp_scope_rules`
  - Passes `mcp-scope` self-inspection with **Grade A** and **0 findings**
- **CI Self-Audit & Examples:**
  - Added `.github/workflows/self-audit.yml` (dogfooding `mcp-scope` on itself in CI with HTML report artifacts)
  - Added copy-paste templates in `examples/mcp-scope.config.json` and `examples/github-action.yml`
- **Official MCP Registry Metadata:**
  - Added `"mcpName": "io.github.TopiTAP/mcp-scope"` in `package.json`

### Use in Claude Desktop / Claude Code / Cursor
```json
{
  "mcpServers": {
    "mcp-scope": {
      "command": "npx",
      "args": ["-y", "@ha282504/mcp-scope@0.5.0", "mcp"]
    }
  }
}
```
