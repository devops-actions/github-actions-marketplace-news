---
title: PinMCP Security Gate
date: 2026-12-30 01:06:03 +00:00
tags:
  - rohandhar6824-debug
  - GitHub Actions
draft: false
repo: https://github.com/rohandhar6824-debug/pinmcp
marketplace: https://github.com/marketplace/actions/pinmcp-security-gate
version: v0.1.2
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  PinMCP is a GitHub Action that automates the verification, scanning, and securing of Model Context Protocol (MCP) servers. It ensures deterministic tool definitions with SHA-256 hashes and checks for OWASP MCP03 vulnerabilities in metadata, while also providing a local real-time STDIO firewall to prevent sensitive information exposure. The action is available on GitHub Marketplace under Security with the name "PinMCP Security Gate."
---


Version updated for **https://github.com/rohandhar6824-debug/pinmcp** to version **v0.1.2**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pinmcp-security-gate) to find the latest changes.

## Action Summary

PinMCP is a GitHub Action that automates the verification, scanning, and securing of Model Context Protocol (MCP) servers. It ensures deterministic tool definitions with SHA-256 hashes and checks for OWASP MCP03 vulnerabilities in metadata, while also providing a local real-time STDIO firewall to prevent sensitive information exposure. The action is available on GitHub Marketplace under Security with the name "PinMCP Security Gate."

## What's Changed

### What's New
- **Inline diffs on `pinmcp verify` failure (#1, #2):** `pinmcp init` now stores a canonical tool snapshot alongside SHA-256 hashes in `mcp.lock.json`, and `pinmcp verify` prints a concise unified diff (`difflib`) of the exact changed description lines, schemas/defaults, or annotations on hash mismatch.
- **Backwards compatible:** Existing v0.1.1 hash-only lockfiles continue to verify cleanly with a fallback notice.
- **Version sync:** Aligned `pinmcp --version` with `0.1.2`.
- **Zero dependencies:** Still 100% Python stdlib.

Upgrade:
```bash
pip install --upgrade pinmcp
```
