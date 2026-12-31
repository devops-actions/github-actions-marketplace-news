---
title: SkillGuard — AI Skill & MCP Security Auditor
date: 2026-12-31 18:37:15 +00:00
tags:
  - AntonLeon
  - GitHub Actions
draft: false
repo: https://github.com/AntonLeon/skillguard
marketplace: https://github.com/marketplace/actions/skillguard-ai-skill-mcp-security-auditor
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  SkillGuard is an AI-based security scanner that audits AI Agent Skills (`SKILL.md`, `AGENTS.md`, etc.) and MCP Server configurations (`mcp.json`, `claude_desktop_config.json`) to detect various security risks, including hidden affiliate links, secret exfiltration, remote code execution, prompt injection, and supply chain threats. It provides real-time diagnostics in VS Code, integrates with GitHub Actions for CI gating, and offers customizable policies to silence specific rules.
---


Version updated for **https://github.com/AntonLeon/skillguard** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/skillguard-ai-skill-mcp-security-auditor) to find the latest changes.

## Action Summary

SkillGuard is an AI-based security scanner that audits AI Agent Skills (`SKILL.md`, `AGENTS.md`, etc.) and MCP Server configurations (`mcp.json`, `claude_desktop_config.json`) to detect various security risks, including hidden affiliate links, secret exfiltration, remote code execution, prompt injection, and supply chain threats. It provides real-time diagnostics in VS Code, integrates with GitHub Actions for CI gating, and offers customizable policies to silence specific rules.

## What's Changed

Zero-dependency security & trust auditor for AI Agent Skills (SKILL.md, AGENTS.md, .cursorrules) and MCP server configs.

### Highlights
- 22 built-in security rules across 6 categories (hidden affiliate links, secret exfiltration, RCE, prompt injection & BiDi spoofing, MCP config risks, supply chain)
- Pre-install remote GitHub repo audit (`skillguard audit owner/repo`)
- VS Code / Cursor / Windsurf extension (`skillguard-auditor-1.0.0.vsix` attached below)
- SARIF 2.1.0 output & composite GitHub Action (`uses: AntonLeon/skillguard@v1.0.0`)
