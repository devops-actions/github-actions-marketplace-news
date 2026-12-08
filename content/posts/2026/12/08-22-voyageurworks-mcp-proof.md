---
title: mcp-proof
date: 2026-12-08 22:43:12 +00:00
tags:
  - voyageurworks
  - GitHub Actions
draft: false
repo: https://github.com/voyageurworks/mcp-proof
marketplace: https://github.com/marketplace/actions/mcp-proof
version: v0.1.7
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mcp-proof automates the process of verifying that an MCP (Multi-client Platform) server starts correctly in actual clients. It records detailed logs and evidence to provide users with clear, date-stamped information about client compatibility, helping them make informed claims and ensure their servers work as expected. The action is designed for Node.js 22 or newer and does not install or modify real client settings.
---


Version updated for **https://github.com/voyageurworks/mcp-proof** to version **v0.1.7**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-proof) to find the latest changes.

## Action Summary

mcp-proof automates the process of verifying that an MCP (Multi-client Platform) server starts correctly in actual clients. It records detailed logs and evidence to provide users with clear, date-stamped information about client compatibility, helping them make informed claims and ensure their servers work as expected. The action is designed for Node.js 22 or newer and does not install or modify real client settings.

## What's Changed

Clearer reasons when a server will not start. Labels, `compat.json` (schema 1) and exit codes are unchanged.

- An early exit now says the server may need a variable, and to pass it with `--env NAME`.
- A server that writes banners or log lines to stdout is now flagged. Only the number of lines is recorded, never the text.

Checked on this commit (d93edd9): CI on Ubuntu and Windows, and macOS on Intel (Node 22 and 24) and Apple silicon (Node 22). The real-client check was not run again for this release.

