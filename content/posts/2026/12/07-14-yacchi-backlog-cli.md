---
title: Setup Backlog CLI
date: 2026-12-07 14:18:47 +00:00
tags:
  - yacchi
  - GitHub Actions
draft: false
repo: https://github.com/yacchi/backlog-cli
marketplace: https://github.com/marketplace/actions/setup-backlog-cli
version: v0.36.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, Backlog CLI, allows users to interact with the Backlog project management tool via a terminal and an AI agent. It provides a Remote MCP server and OAuth relay server to simplify access control and collaboration. Key features include:
  
  1. **Remote MCP Server**: Allows users to manage projects without needing API keys.
  2. **OAuth Relay Server**: Uses client secrets to secure authentication, ensuring sensitive information is kept on the server side.
  3. **Organization-Level Control**: Enables administrators to restrict or allow specific commands for different tenants.
  4. **AI-Safe Text Editing**: Supports searching and replacing text within documents, detecting conflicts when merging patches (patch editing).
  5. **Backlog Syntax Conversion**: Converts all project-related tasks and wikis into GitHub Flavored Markdown format for easier organization and rollback.
  
  This tool simplifies the process of managing projects by providing a single unified interface accessible via terminal or AI interfaces.
---


Version updated for **https://github.com/yacchi/backlog-cli** to version **v0.36.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-backlog-cli) to find the latest changes.

## Action Summary

This GitHub Action, Backlog CLI, allows users to interact with the Backlog project management tool via a terminal and an AI agent. It provides a Remote MCP server and OAuth relay server to simplify access control and collaboration. Key features include:

1. **Remote MCP Server**: Allows users to manage projects without needing API keys.
2. **OAuth Relay Server**: Uses client secrets to secure authentication, ensuring sensitive information is kept on the server side.
3. **Organization-Level Control**: Enables administrators to restrict or allow specific commands for different tenants.
4. **AI-Safe Text Editing**: Supports searching and replacing text within documents, detecting conflicts when merging patches (patch editing).
5. **Backlog Syntax Conversion**: Converts all project-related tasks and wikis into GitHub Flavored Markdown format for easier organization and rollback.

This tool simplifies the process of managing projects by providing a single unified interface accessible via terminal or AI interfaces.

## What's Changed

## Changelog
* 488f93897461aa637dabf509f0916e736fe65fbb Merge pull request #49 from yacchi/feature/relay-mcp-memory-1769
* 8a5911151cb00f70f97e95bddbb0828a8411384e perf(relay-aws): MCP 有効時の Lambda メモリを 1769MB（1 vCPU）にする


