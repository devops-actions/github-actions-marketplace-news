---
title: mcp-proof
date: 2026-12-30 10:03:57 +00:00
tags:
  - voyageurworks
  - GitHub Actions
draft: false
repo: https://github.com/voyageurworks/mcp-proof
marketplace: https://github.com/marketplace/actions/mcp-proof
version: v0.2.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  mcp-proof is an automated testing tool for verifying that an MCP (Middleware Client Protocol) server can be started by different clients. It automates the process of starting each client in a fresh throwaway environment, records the conversation between the client and the server, and provides a report indicating whether the server started successfully or not. The tool supports multiple platforms and Node versions, making it suitable for testing on various hardware and operating systems.
---


Version updated for **https://github.com/voyageurworks/mcp-proof** to version **v0.2.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-proof) to find the latest changes.

## Action Summary

mcp-proof is an automated testing tool for verifying that an MCP (Middleware Client Protocol) server can be started by different clients. It automates the process of starting each client in a fresh throwaway environment, records the conversation between the client and the server, and provides a report indicating whether the server started successfully or not. The tool supports multiple platforms and Node versions, making it suitable for testing on various hardware and operating systems.

## What's Changed

Fixes for what a first-time user ran into. Labels, `compat.json` and exit codes are unchanged.

**If you use mcp-proof inside WSL, please update.** A `claude` or `grok` that is only installed on Windows was started there, and a Windows program does not receive the throwaway home, so a run could reach your real settings. It now counts as not installed. If you ran 0.2.0 or older that way, the [changelog](https://github.com/voyageurworks/mcp-proof/blob/v0.2.1/CHANGELOG.md) says where to look for a leftover server named `proofsrv`. We never reproduced this with a real client.

- A missing `--`, a whole command in quotes, and a folder given to `badge` or `table` now say what to do.
- A server that prints to standard output gets its warning in the terminal too, not only in the table.
- `setup` prints a command that you can paste into PowerShell 5.1, cmd and bash.
- The README starts with a short recording: a server that works, and one that does not.

Checked on commit `6f2144b`: 398 tests on Windows, 407 on Ubuntu in WSL, and the CI matrix including macOS.

