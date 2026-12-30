---
title: TraceGuard agent access check
date: 2026-12-30 01:23:32 +00:00
tags:
  - Impto-dev
  - GitHub Actions
draft: false
repo: https://github.com/Impto-dev/traceguard-cli
marketplace: https://github.com/marketplace/actions/traceguard-agent-access-check
version: v0.4.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  TraceGuard is a tool that reads the settings of Claude Code, Codex, and Antigravity CLI agents in your project to identify potential risks such as accessing secrets and running commands without permission. It provides explanations for each risk and allows you to fix them by copying suggested fixes. This tool helps users understand and manage their agent configurations more securely.
---


Version updated for **https://github.com/Impto-dev/traceguard-cli** to version **v0.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/traceguard-agent-access-check) to find the latest changes.

## Action Summary

TraceGuard is a tool that reads the settings of Claude Code, Codex, and Antigravity CLI agents in your project to identify potential risks such as accessing secrets and running commands without permission. It provides explanations for each risk and allows you to fix them by copying suggested fixes. This tool helps users understand and manage their agent configurations more securely.

## What's Changed

See what Claude Code, Codex and Antigravity CLI can do on your computer, in plain words. Pick a project and read the report. It never changes your settings and sends nothing anywhere.

## What's new

- **See what Claude Code really used.** The new **Used** tab compares what it can do without asking with what it did in this project in the last 30 days. Where it can, it shows how to take out what you don't need. In a terminal: `scan --used`
- **It's off until you ask.** It reads your past Claude Code sessions on your computer, and shows only counts, dates and the names of well-known programs. Nothing is saved or sent. [What it reads](https://github.com/Impto-dev/traceguard-cli/blob/v0.4.0/docs/privacy.md#past-sessions-only-if-you-ask)
- **It says "Can't tell" when it isn't sure.** That happens often if Claude runs a lot of commands, because a command can open files without naming them.

This works only for Claude Code so far. The pull request check works as before.

Run it with Node 22 or later: `npx @traceguard/cli scan --project path/to/your/project`

## Download the app

You don't need a terminal, Node or npm for these.

| System | File |
|---|---|
| Windows (Intel or AMD) | `TraceGuard.exe` |
| macOS (Apple chip) | `TraceGuard-mac.zip` |
| Linux (64-bit Intel or AMD) | `TraceGuard-linux.tar.gz` |

[How to open it, and how to stop it](https://github.com/Impto-dev/traceguard-cli/blob/v0.4.0/docs/app.md)

## Before you open it

- **It isn't signed, so your computer will warn you.** Windows says "Windows protected your PC", and macOS says it can't check the app. Smart App Control on Windows may block it completely. Don't turn off your computer's security to run it. You can use the npm version instead.
- **The macOS and Linux files haven't been opened by hand.** They start and scan in automatic tests. If you try one, please [say how it went](https://github.com/Impto-dev/traceguard-cli/issues).

## What it can't do

It gives you visibility and doesn't block anything. Some things are out of its sight, and the report lists them. [What it can't see](https://github.com/Impto-dev/traceguard-cli/blob/v0.4.0/docs/limits.md)

## Check your download

SHA-256 of each file:

```
5e6cdf5348b440b3aadd0a4e53fb45afc80d0b6280b0fe584115f62f4bfe9197  TraceGuard.exe
65f9d72c53b82fbcadac87cd3a753e9a17af34e457112e5d16a5bbfdee85dfda  TraceGuard-mac.zip
25add90016b3d336e50c15bffe176b41aa80125b8bb7160a8d38c0ba3d45cac0  TraceGuard-linux.tar.gz
```

