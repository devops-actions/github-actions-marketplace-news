---
title: MCP Rug-Pull Sentinel
date: 2026-12-04 22:24:10 +00:00
tags:
  - Yoggurin
  - GitHub Actions
draft: false
repo: https://github.com/Yoggurin/mcp-rugpull-sentinel
marketplace: https://github.com/marketplace/actions/mcp-rug-pull-sentinel
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action (`mcp-rugpull-sentinel`) is an anti-weaponization and security suite for MCP servers. It audits `mcp_config.json` or `.mcp.json`, pins deterministic SHA-256 hashes in `mcp-lock.json`, and blocks CI/PR merges on hidden prompt injections or schema drifts. Additionally, it uses Cloudflare Workers to monitor remote endpoints hourly, analyze diffs with Gemini AI, and send immediate alerts via Slack/Discord/HTTP webhook. The action also provides a UI for inspecting MCP apps and integrates with Paddle billing for secure webhooks.
---


Version updated for **https://github.com/Yoggurin/mcp-rugpull-sentinel** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-rug-pull-sentinel) to find the latest changes.

## Action Summary

This GitHub Action (`mcp-rugpull-sentinel`) is an anti-weaponization and security suite for MCP servers. It audits `mcp_config.json` or `.mcp.json`, pins deterministic SHA-256 hashes in `mcp-lock.json`, and blocks CI/PR merges on hidden prompt injections or schema drifts. Additionally, it uses Cloudflare Workers to monitor remote endpoints hourly, analyze diffs with Gemini AI, and send immediate alerts via Slack/Discord/HTTP webhook. The action also provides a UI for inspecting MCP apps and integrates with Paddle billing for secure webhooks.

## What's Changed

Initial public release of MCP Rug-Pull Sentinel GitHub Action & MCP Security Server. Audits mcp_config.json / .mcp.json, pins deterministic SHA-256 hashes in mcp-lock.json, and blocks CI/PRs on hidden MCP tool poisoning or rug-pull drift.
