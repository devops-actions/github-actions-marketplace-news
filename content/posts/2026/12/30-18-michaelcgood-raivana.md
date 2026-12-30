---
title: Raivana MCP Scan
date: 2026-12-30 18:38:29 +00:00
tags:
  - michaelcgood
  - GitHub Actions
draft: false
repo: https://github.com/michaelcgood/raivana
marketplace: https://github.com/marketplace/actions/raivana-mcp-scan
version: v0.3.18
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  raivana prevents malicious tool calls that could leak sensitive information by analyzing MCP configurations and enforcing rules that block potentially harmful actions such as sending private data or untrusted text. It helps developers identify and mitigate the lethal trifecta of reading private data, untrusted input, and egressing data.
---


Version updated for **https://github.com/michaelcgood/raivana** to version **v0.3.18**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/raivana-mcp-scan) to find the latest changes.

## Action Summary

raivana prevents malicious tool calls that could leak sensitive information by analyzing MCP configurations and enforcing rules that block potentially harmful actions such as sending private data or untrusted text. It helps developers identify and mitigate the lethal trifecta of reading private data, untrusted input, and egressing data.

## What's Changed


- **Security: a repository's MCP config can no longer hide what the guard knows about a server.** A project's config file could
  replace the user's own server of the same name (Claude Code) or the user's label, and take over a tool's name with a
  longer server name (`crm__prod` for `crm`). One in a nested folder hid the project's. The guard then took a known
  server for an unknown or a read-only one, and could allow a call that sends private data out. Now every definition
  the guard can see counts, and a project's only adds to what the user set up.
- **Security: the guard keeps the project's servers when an agent changes folder**, where the client says which project is
  open: Claude Code, Gemini CLI, Devin, and Cursor's workspace folders. It also reads `.claude.json` where
  `CLAUDE_CONFIG_DIR` puts it.
- The guard can refuse more than before: a project's `--read-only` or `--isolated` does not relax a server the user also set up
  without it; two servers of a project whose names begin alike (`github` and `github_docs` in Copilot) count together;
  what `raivana hook sync` once found under a name counts for a project's server of that name; and a broken MCP config
  in any folder above the current one refuses MCP calls.
- Rerun `raivana guard install`, or update the plugin, to get the guard's fixes: the installed guard is a copy.
- **`raivana scan` copes better with hostile configs.** A long command or hundreds of servers made it run for minutes; deep
  nesting, a number for `args` or half a character stopped it with a traceback; and control characters in a server
  name reached the terminal and the CI log.


