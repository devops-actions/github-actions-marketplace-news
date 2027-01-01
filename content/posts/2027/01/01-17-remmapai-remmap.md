---
title: RemMap AI Security Scan
date: 2027-01-01 17:58:11 +00:00
tags:
  - remmapai
  - GitHub Actions
draft: false
repo: https://github.com/remmapai/remmap
marketplace: https://github.com/marketplace/actions/remmap-ai-security-scan
version: v0.28.4
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The RemMap GitHub Action automates the detection and auditing of AI agents, MCP configurations, skill files, Dockerfiles, CI/CD files, dependency manifests, and generates SARIF and OCSF reports. It integrates with various platforms including GitHub, GitLab, pre-commit, and supports OWASP Top 10 security tags. The action is zero-runtime dependencies, includes a bundled TOML parser for Python 3.10, and supports SARIF 2.1.0 and OCSF 1.3.0 Security Findings tagging.
---


Version updated for **https://github.com/remmapai/remmap** to version **v0.28.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remmap-ai-security-scan) to find the latest changes.

## Action Summary

The RemMap GitHub Action automates the detection and auditing of AI agents, MCP configurations, skill files, Dockerfiles, CI/CD files, dependency manifests, and generates SARIF and OCSF reports. It integrates with various platforms including GitHub, GitLab, pre-commit, and supports OWASP Top 10 security tags. The action is zero-runtime dependencies, includes a bundled TOML parser for Python 3.10, and supports SARIF 2.1.0 and OCSF 1.3.0 Security Findings tagging.

## What's Changed

## RemMap v0.28.4

### Added
- **Local agent code execution rule (A2A030)**: detects Google ADK, AutoGen, and LangChain executors that run model-generated code directly on the host.
- **Gateway fail-open rule (GWY007)**: detects LiteLLM gateway configurations that allow requests when the authentication database is unavailable.
- **Ollama browser origin rule (MDL043)**: detects universal wildcard origins in OLLAMA_ORIGINS.
- **vLLM prefix caching rule (OPT028)**: identifies vLLM configurations that explicitly disable automatic prefix caching.
- **MCP SDK v2 protocol rule (MCP043)**: identifies TypeScript and JavaScript servers on MCP SDK v2 that still connect through legacy-only transports.
- **MCP environment transmission rule (MCP044)**: flags MCP and agent code that sends bulk environment data to a hardcoded external HTTP endpoint.
- **MCP compact JSON optimization (OPT027)**: identifies indented JSON returned as MCP text content.

- **Rule catalog**: 942 built-in rules across 11 modular scanners.

### Fixed
- **MCP launcher pinning (MCP007)**: covers Bun, pnpm, Yarn, npm, uv tool runners, Windows command wrappers, and mutable Docker or Podman images.
- **Skill reference checks (SKL036)**: recognizes example placeholders, generated files, and references resolved beneath a directory declared by the same section.

- **Testing**: 1,787 automated tests passed.

**Full Changelog**: https://github.com/remmapai/remmap/compare/v0.28.3...v0.28.4

