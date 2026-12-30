---
title: RemMap AI Security Scan
date: 2026-12-30 10:07:10 +00:00
tags:
  - remmapai
  - GitHub Actions
draft: false
repo: https://github.com/remmapai/remmap
marketplace: https://github.com/marketplace/actions/remmap-ai-security-scan
version: v0.24.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  RemMap automates security auditing and scanning across various AI agents, MCP configurations, and skills on a machine or repository. It uses SARIF 2.1.0, OCSF 1.3.0 Security Findings, and OWASP Agentic/MCP Top 10 tags to provide comprehensive security insights. The action supports auto-discovery and auditing of AI agents, MCP configs, and skills across different platforms, including GitHub and GitLab, without requiring additional setup beyond a few commands or scripts.
---


Version updated for **https://github.com/remmapai/remmap** to version **v0.24.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remmap-ai-security-scan) to find the latest changes.

## Action Summary

RemMap automates security auditing and scanning across various AI agents, MCP configurations, and skills on a machine or repository. It uses SARIF 2.1.0, OCSF 1.3.0 Security Findings, and OWASP Agentic/MCP Top 10 tags to provide comprehensive security insights. The action supports auto-discovery and auditing of AI agents, MCP configs, and skills across different platforms, including GitHub and GitLab, without requiring additional setup beyond a few commands or scripts.

## What's Changed

## What's New in v0.24.0

- **First-class AI Optimization pillar (OPT001-OPT019)**: deterministic, zero-dependency checks for MCP tool/config bloat, always-loaded instruction and context bloat, missing prompt caching, missing output and agent-loop caps, frontier-model overkill, sequential LLM and embedding calls, unstructured JSON scraping, oversized RAG retrieval, and unbounded tool output.
- **Deterministic workload offloading (OPT017-OPT019)**: flags LLM calls used for deterministic validation, parsing, format conversion, arithmetic, aggregation, static lookup routing, and repeated identical templating turns.
- **remmap optimize impact summary**: quantified token savings plus a Deterministic Offload Score (0-100) and a 3-tier routing recommendation (deterministic code, small/local model, or keep/optimize frontier).
- **Optimization auto-fixers**: remmap fix --rule OPT005,OPT009,OPT010 flips overbroad alwaysApply: true in glob-scoped Cursor .mdc rules and inserts AST-verified max_tokens and agent-loop caps.

981/981 tests passing.

