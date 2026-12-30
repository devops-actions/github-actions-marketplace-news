---
title: Raivana MCP Scan
date: 2026-12-30 10:02:58 +00:00
tags:
  - michaelcgood
  - GitHub Actions
draft: false
repo: https://github.com/michaelcgood/raivana
marketplace: https://github.com/marketplace/actions/raivana-mcp-scan
version: v0.3.17
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  raivana is an offline tool that identifies potential vulnerabilities in MCP configurations by checking for combinations of servers that could allow unauthorized access to private data, untrusted text, and egress. It provides a pre-tool hook for Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Devin Desktop, and other language models, which prevents future calls that could send sensitive information out if any session has already accessed private data or read untrusted text. The tool is written in Python and can be run locally without requiring an account, API key, or model.
---


Version updated for **https://github.com/michaelcgood/raivana** to version **v0.3.17**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/raivana-mcp-scan) to find the latest changes.

## Action Summary

raivana is an offline tool that identifies potential vulnerabilities in MCP configurations by checking for combinations of servers that could allow unauthorized access to private data, untrusted text, and egress. It provides a pre-tool hook for Claude Code, Codex, Cursor, Gemini CLI, GitHub Copilot, Devin Desktop, and other language models, which prevents future calls that could send sensitive information out if any session has already accessed private data or read untrusted text. The tool is written in Python and can be run locally without requiring an account, API key, or model.

## What's Changed


- **Security: a forked Claude Code session keeps what it already holds.** A fork (`/branch`, `--fork-session`) gets a new
  session id, so the guard started a clean record although the conversation still contained the private data and the
  untrusted input, and allowed a call that could send them out. A fork now starts with its parent's record. It needs
  the session transcript that Claude Code keeps on this machine; a fork without one still starts clean.
  `raivana guard log --all` shows what a fork brought along.
- **Guard: works on Python 3.9 again**, the `python3` that comes with macOS. There it refused calls to the MCP
  servers it knows, with a TypeError.
- **Security: `raivana serve` and `raivana serve-authzen` on this machine answer only requests addressed to this machine.**
  A web page open in your browser could point its own domain at them (DNS rebinding) while they ran, and read saved
  policies, start model calls, or ask for decisions. A proxy in front of either must now send a local Host header;
  `serve-authzen` also accepts the host in `--public-url`. With `--host 0.0.0.0` nothing is checked, as before:
  set `RAIVANA_SERVER_TOKEN` for `raivana serve`.
- Rerun `raivana guard install`, or update the plugin, to get the guard's fixes: the installed guard is a copy.
- **Distribution:** multi-arch Docker image on GHCR, published on release.


