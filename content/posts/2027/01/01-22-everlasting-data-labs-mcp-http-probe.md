---
title: "MCP Streamable HTTP Probe & Schema Linter"
date: 2027-01-01 22:36:04 +00:00
tags:
  - "everlasting-data-labs"
  - GitHub Actions
draft: false
repo: "https://github.com/everlasting-data-labs/mcp-http-probe"
marketplace: "https://github.com/marketplace/actions/mcp-streamable-http-probe-schema-linter"
version: "v0.1.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action `mcp-http-probe` automates the probing and validation of MCP Streamable HTTP endpoints, ensuring compliance with JSON Schemas, measuring latency, and emitting SARIF reports. It detects issues such as invalid tool names, schema violations, and SSRF vulnerabilities. The action is designed for CI/CD integration, providing automatic testing and reporting through `$GITHUB_STEP_SUMMARY` and GitHub Security Alerts via SARIF 2.1.0."
---


Version updated for **https://github.com/everlasting-data-labs/mcp-http-probe** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-streamable-http-probe-schema-linter) to find the latest changes.

## Action Summary

The GitHub Action `mcp-http-probe` automates the probing and validation of MCP Streamable HTTP endpoints, ensuring compliance with JSON Schemas, measuring latency, and emitting SARIF reports. It detects issues such as invalid tool names, schema violations, and SSRF vulnerabilities. The action is designed for CI/CD integration, providing automatic testing and reporting through `$GITHUB_STEP_SUMMARY` and GitHub Security Alerts via SARIF 2.1.0.

## What's Changed

## What's New in v0.1.1

- **GitHub Action (`action.yml`)**: Composite GitHub Action (`everlasting-data-labs/mcp-http-probe@v0.1.1`) to probe MCP Streamable HTTP (`/mcp`) endpoints and lint JSON Schema Draft 2020-12 tool definitions directly in CI.
- **SARIF 2.1.0 & Code Scanning**: Emit GitHub Code Scanning compliant SARIF (`--sarif-out` / `upload-sarif: true`) with structured JSON (`--json-out`) and Markdown `$GITHUB_STEP_SUMMARY` reports (`--summary-out`).
- **PyPI Package**: Install standalone zero-dependency CLI via `pip install mcp-http-probe`.
- **Interactive Browser Inspector**: Test live endpoints at https://tools.cuhuuhoang.com/mcp-http-tester

