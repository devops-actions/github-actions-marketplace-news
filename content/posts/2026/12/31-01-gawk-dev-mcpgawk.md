---
title: mcpgawk — MCP hygiene gate
date: 2026-12-31 01:28:01 +00:00
tags:
  - gawk-dev
  - GitHub Actions
draft: false
repo: https://github.com/gawk-dev/mcpgawk
marketplace: https://github.com/marketplace/actions/mcpgawk-mcp-hygiene-gate
version: v0.1.114
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **mcpgawk** automates security and compliance tasks by monitoring and auditing calls made to Model Context Protocol (MCP) servers. It checks every call against a baseline approved by the user and blocks changes that might violate policies or introduce new risks. The tool runs on the user's machine, ensuring that servers, approvals, and call logs remain local and secure.
---


Version updated for **https://github.com/gawk-dev/mcpgawk** to version **v0.1.114**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcpgawk-mcp-hygiene-gate) to find the latest changes.

## Action Summary

**mcpgawk** automates security and compliance tasks by monitoring and auditing calls made to Model Context Protocol (MCP) servers. It checks every call against a baseline approved by the user and blocks changes that might violate policies or introduce new risks. The tool runs on the user's machine, ensuring that servers, approvals, and call logs remain local and secure.

## What's Changed

No change to the VS Code extension itself; everything below is in the `mcpgawk` CLI, its guard hook and
its panel.

These are corrections to what mcpgawk tells you. What it blocks and what it lets through is unchanged.

### Fixed

- **On a locked machine, a blocked call to a server mcpgawk has never seen now tells you what to do.** It
  used to say "Review it, then approve it", with nothing to review. It now says to run `mcpgawk scan`, and
  what to do whether or not the scan finds the server.
- **The panel no longer says that a first scan approves a server.** A scan records the server's tools; only
  you approve it.
- **The Decisions page names what protects an approval**: the approval code, shown in the terminal where
  you started the panel. It used to name something else.
- **A blocked call says if you have approved the server since**, and when.
- **Lists of calls not checked add up.** The panel and `mcpgawk status` name the busiest servers, then count
  the calls to the rest.
- **"Not now" on the review screen moves you to 2 of 7.** It used to show 1 of 6.
- **The panel's code date covers all of mcpgawk's code**, not one file.
- **The Platform build includes its third-party licence notices** (`THIRD_PARTY_LICENSES.md`).

### Known limits

- **Codex, Gemini CLI, Windsurf and Kimi still show the old message for a server mcpgawk has never seen.**
  They have no message that only you read, and mcpgawk does not give an agent the approval command.
- **The panel's "What it means" line also keeps the old message** for those calls.

