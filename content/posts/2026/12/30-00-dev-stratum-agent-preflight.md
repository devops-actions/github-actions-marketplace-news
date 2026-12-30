---
title: Agent Preflight Security Gate
date: 2026-12-30 00:19:40 +00:00
tags:
  - dev-stratum
  - GitHub Actions
draft: false
repo: https://github.com/dev-stratum/agent-preflight
marketplace: https://github.com/marketplace/actions/agent-preflight-security-gate
version: v0.6.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates model migration checks, MCP configuration verification, and agent code validation prior to changes being deployed. It runs offline using Python 3.10+ and provides CLI tools that help identify potential issues in the system's architecture, configurations, and codebase. The action supports various formats for reporting findings and can be used with different input options like staged files or specific rules to focus on critical areas of the project.
---


Version updated for **https://github.com/dev-stratum/agent-preflight** to version **v0.6.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-preflight-security-gate) to find the latest changes.

## Action Summary

This GitHub Action automates model migration checks, MCP configuration verification, and agent code validation prior to changes being deployed. It runs offline using Python 3.10+ and provides CLI tools that help identify potential issues in the system's architecture, configurations, and codebase. The action supports various formats for reporting findings and can be used with different input options like staged files or specific rules to focus on critical areas of the project.

## What's Changed

### Added
- **Expanded NVD-verified Python & npm MCP CVE pack (`APF306`)**:
  - `fastmcp`: `CVE-2026-32871` (`< 3.2.0` SSRF) and `CVE-2026-156830` (`4.0.0 <= v < 4.2.8` authorization flaw; `3.4.17` on 3.x stays clean).
  - `mcp-atlassian`: `CVE-2026-27825` / `CVE-2026-27826` (`< 0.17.0` arbitrary file write/RCE & SSRF; `>= 0.22.0` recommended).
  - `model-context-shell`: `CVE-2026-160183` (unpatched allowlist bypass).
  - `@pulumi/mcp-server`: `CVE-2026-82515` (`0.1.6 <= v < 0.3.0` missing authentication, Dec 29, 2026).
  - `openclaw`: `CVE-2026-161555` (`<= 2026.12.23` `OpenShellFsBridge` host `.git`/hooks access, Dec 29, 2026).
- Updated `README.md` advisory coverage summary and added `tests/test_v065_cve_pack.py`.

