---
title: "Rowan SAST"
date: 2027-01-02 02:51:18 +00:00
tags:
  - "hedgerow-dev"
  - GitHub Actions
draft: false
repo: "https://github.com/hedgerow-dev/rowan"
marketplace: "https://github.com/marketplace/actions/rowan-sast"
version: "v2.2.1"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "**Rowan finds security issues in code by tracing input across files and functions to identify dangerous interactions with external inputs, providing evidence to validate findings. It automates the process of identifying potential security vulnerabilities before they can be exploited. The action is useful for developers to ensure their applications are secure by detecting risks related to command injection, SQL/NoSQL injection, path traversal, SSRF, and other common security threats.**"
---


Version updated for **https://github.com/hedgerow-dev/rowan** to version **v2.2.1**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rowan-sast) to find the latest changes.

## Action Summary

**Rowan finds security issues in code by tracing input across files and functions to identify dangerous interactions with external inputs, providing evidence to validate findings. It automates the process of identifying potential security vulnerabilities before they can be exploited. The action is useful for developers to ensure their applications are secure by detecting risks related to command injection, SQL/NoSQL injection, path traversal, SSRF, and other common security threats.**

## What's Changed

- Cross-file JS/TS MCP tool handler resolution for server.tool, server.registerTool, and setRequestHandler(CallToolRequestSchema, handler).\n- Extended ts-mcp-http-no-origin-check for Node server.on('request') / addListener('request') and suppressed false positives from createMcpExpressApp and sibling app.use auth/origin middleware.\n- Added py-ssrf-follow-redirects check and digit path segment SSRF guards.
