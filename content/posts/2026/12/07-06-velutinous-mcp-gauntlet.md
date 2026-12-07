---
title: mcp-gauntlet
date: 2026-12-07 06:50:35 +00:00
tags:
  - velutinous
  - GitHub Actions
draft: false
repo: https://github.com/velutinous/mcp-gauntlet
marketplace: https://github.com/marketplace/actions/mcp-gauntlet
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mcp-gauntlet automates the process of testing an MCP server against various clients to identify potential issues such as invalid tool names, schema errors, and other problems that can cause client failures. It ensures that the server's responses are compatible across different clients by checking protocol compliance, name validation rules, schema integrity, documentation completeness, and cost considerations.
---


Version updated for **https://github.com/velutinous/mcp-gauntlet** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-gauntlet) to find the latest changes.

## Action Summary

mcp-gauntlet automates the process of testing an MCP server against various clients to identify potential issues such as invalid tool names, schema errors, and other problems that can cause client failures. It ensures that the server's responses are compatible across different clients by checking protocol compliance, name validation rules, schema integrity, documentation completeness, and cost considerations.

## What's Changed

- New rule `budget/tool-count`: an error for OpenAI when a server lists more than 128 tools (the API rejects the request), and a warning above `budget.tools` (default 40), because clients share one per-request tool cap across every enabled server.


