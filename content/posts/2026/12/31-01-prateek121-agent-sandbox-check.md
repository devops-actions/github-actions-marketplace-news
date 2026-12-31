---
title: Agent Sandbox Check
date: 2026-12-31 01:54:59 +00:00
tags:
  - prateek121
  - GitHub Actions
draft: false
repo: https://github.com/prateek121/agent-sandbox-check
marketplace: https://github.com/marketplace/actions/agent-sandbox-check
version: v1.1.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Agent Sandbox Check action automates Docker sandbox compliance checks by analyzing Docker inspect and Compose configurations. It reviews offline jobs to ensure they meet security policies such as read-only root filesystems and privileged mode restrictions. The tool helps identify potential vulnerabilities in container configurations, providing insights into non-compliant settings.
---


Version updated for **https://github.com/prateek121/agent-sandbox-check** to version **v1.1.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-sandbox-check) to find the latest changes.

## Action Summary

The Agent Sandbox Check action automates Docker sandbox compliance checks by analyzing Docker inspect and Compose configurations. It reviews offline jobs to ensure they meet security policies such as read-only root filesystems and privileged mode restrictions. The tool helps identify potential vulnerabilities in container configurations, providing insights into non-compliant settings.

## What's Changed

Review Docker Compose JSON before starting a container. The existing inspect mode is unchanged.

Compose accepted all 12 synthetic configurations. The offline policy flagged the nine expected violations and left three controls clean.

[Install the CLI](https://github.com/prateek121/agent-sandbox-check/blob/v1.1.0/README.md#install-and-test) · [Use the GitHub Action](https://github.com/prateek121/agent-sandbox-check/blob/v1.1.0/README.md#github-actions) · [Configure local MCP](https://github.com/prateek121/agent-sandbox-check/blob/v1.1.0/README.md#local-mcp-server)

The wheel supports Python 3.9+. For agent clients, install the optional MCP extra with Python 3.10+ or use the MCPB 0.4 bundle with uv. The server reads operator-selected local inputs and returns a structured summary. The example configuration requires local fixture paths.

Verify downloads against SHA256SUMS. The synthetic benchmarks cover only the documented cases.

