---
title: TraceGuard agent access check
date: 2026-12-30 11:02:54 +00:00
tags:
  - Impto-dev
  - GitHub Actions
draft: false
repo: https://github.com/Impto-dev/traceguard-cli
marketplace: https://github.com/marketplace/actions/traceguard-agent-access-check
version: v0.5.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  TraceGuard is an open-source tool that reads the settings of AI coding agents like Claude Code, Codex, and Antigravity CLI to explain them in plain words. It helps users understand what risks are associated with these agents and provides a fix they can copy for each risk. TraceGuard does not read or change any user data and ensures secret values remain hidden. It is free and runs only on the user's computer without sending any information anywhere, making it secure and reliable.
---


Version updated for **https://github.com/Impto-dev/traceguard-cli** to version **v0.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/traceguard-agent-access-check) to find the latest changes.

## Action Summary

TraceGuard is an open-source tool that reads the settings of AI coding agents like Claude Code, Codex, and Antigravity CLI to explain them in plain words. It helps users understand what risks are associated with these agents and provides a fix they can copy for each risk. TraceGuard does not read or change any user data and ensures secret values remain hidden. It is free and runs only on the user's computer without sending any information anywhere, making it secure and reliable.

## What's Changed

See what Claude Code, Codex and Antigravity CLI can do on your computer, in plain words. Pick a project and read the report. It never changes your settings and sends nothing anywhere.

## What's new

- **The Used tab now covers Codex too.** It compares what Codex can do without asking with what it did in this project in the last 30 days. In a terminal: `scan --used`
- **For Codex, expect clear answers about web search and MCP servers.** Its command rules and file reads often say "Can't tell", because its sessions don't always show which commands ran. [What the answers mean](https://github.com/Impto-dev/traceguard-cli/blob/v0.5.0/docs/report.md#see-what-was-used)
- **It's still off until you ask, and nothing is saved or sent.** Codex keeps the sessions of all your projects together, so TraceGuard uses the first line of each recent one to find this project's. [What it reads](https://github.com/Impto-dev/traceguard-cli/blob/v0.5.0/docs/privacy.md#past-sessions-only-if-you-ask)
- **An MCP tool that isn't in Codex's `enabled_tools` list now shows as blocked.**

Codex packs older sessions, and reading those needs Node 22.15 or later. The downloads below include a Node that can.

Run it with Node 22 or later: `npx @traceguard/cli scan --project path/to/your/project`

## Download the app

You don't need a terminal, Node or npm for these.

| System | File |
|---|---|
| Windows (Intel or AMD) | `TraceGuard.exe` |
| macOS (Apple chip) | `TraceGuard-mac.zip` |
| Linux (64-bit Intel or AMD) | `TraceGuard-linux.tar.gz` |

[How to open it, and how to stop it](https://github.com/Impto-dev/traceguard-cli/blob/v0.5.0/docs/app.md)

## Before you open it

- **It isn't signed, so your computer will warn you.** Windows says "Windows protected your PC", and macOS says it can't check the app. Smart App Control on Windows may block it completely. Don't turn off your computer's security to run it. You can use the npm version instead.
- **The macOS and Linux files haven't been opened by hand.** They start and scan in automatic tests. If you try one, please [say how it went](https://github.com/Impto-dev/traceguard-cli/issues).

## What it can't do

It gives you visibility and doesn't block anything. Some things are out of its sight, and the report lists them. [What it can't see](https://github.com/Impto-dev/traceguard-cli/blob/v0.5.0/docs/limits.md)

## Check your download

SHA-256 of each file:

```
097860badb65358069d6c1dd054c6318948fe43bb6747611e37e93b06de46504  TraceGuard.exe
c8e431808fffa4f0a87b6e2f3358145da442ef1f5da40e66fe2c19906c421201  TraceGuard-mac.zip
15432ad5940d14473858636ac59d3413c45990429f60f4b8617f27122ed34f33  TraceGuard-linux.tar.gz
```

