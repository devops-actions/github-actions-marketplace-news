---
title: Doorman MCP auth check
date: 2026-12-30 00:23:30 +00:00
tags:
  - davidbolton1
  - GitHub Actions
draft: false
repo: https://github.com/davidbolton1/doorman
marketplace: https://github.com/marketplace/actions/doorman-mcp-auth-check
version: v1.1.4
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  Doorman checks whether an MCP server correctly enforces authentication, authorization, and security standards by testing various client scenarios, including JWTs with no signature, different issuers, and missing audience claims. It helps identify potential issues in MCP implementations by simulating real login attempts and verifying if the server properly rejects invalid tokens or clients that don't follow specifications.
---


Version updated for **https://github.com/davidbolton1/doorman** to version **v1.1.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/doorman-mcp-auth-check) to find the latest changes.

## Action Summary

Doorman checks whether an MCP server correctly enforces authentication, authorization, and security standards by testing various client scenarios, including JWTs with no signature, different issuers, and missing audience claims. It helps identify potential issues in MCP implementations by simulating real login attempts and verifying if the server properly rejects invalid tokens or clients that don't follow specifications.

## What's Changed

One new check in this one. TOK-07 looks at the 401 your server sends for a bad or expired token and makes sure it still carries the `resource_metadata` link.

It's easy to miss because the 401 for no token usually has the link. An expired token is when a client needs it most though. `@hono/mcp` 0.4.5 leaves it out so the client has to guess where to log in. If the document is still at a well-known URI you get a warning and not a failure since the spec allows that.

There are also recipes for the official Ruby and Go SDKs now. Both example servers pass all 31 checks that apply to them.

```bash
npx mcp-doorcheck demo
```
