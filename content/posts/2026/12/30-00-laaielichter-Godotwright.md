---
title: Godotwright receipt
date: 2026-12-30 00:55:12 +00:00
tags:
  - laaielichter
  - GitHub Actions
draft: false
repo: https://github.com/laaielichter/Godotwright
marketplace: https://github.com/marketplace/actions/godotwright-receipt
version: v0.19.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Godotwright action provides tools to assist developers working with Godot 4, such as an API offline, a GDScript review score, a debugger, profiler, and more. It automates tasks like reviewing code quality, running tests headlessly, and merging scenes without using the editor, making it easier for developers to work efficiently with Godot 4.
---


Version updated for **https://github.com/laaielichter/Godotwright** to version **v0.19.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/godotwright-receipt) to find the latest changes.

## Action Summary

The Godotwright action provides tools to assist developers working with Godot 4, such as an API offline, a GDScript review score, a debugger, profiler, and more. It automates tasks like reviewing code quality, running tests headlessly, and merging scenes without using the editor, making it easier for developers to work efficiently with Godot 4.

## What's Changed

## 0.19.0 (a debugger without the editor: 69 tools)

### New

- **`godot_debug` and `godotwright debug`**: Godot's own debugger, headless and without the editor. It stops at every script error and at breakpoints (`player.gd:42`, `Player.take_damage if amount > 5`) and gives the locals, the members in use, what is null or freed, and what the callers held. `enemy.gd:30 log hp, target` writes values down on every hit, `--follow 20` shows what each line changed, and a game can stand still between calls: step, next, out, continue, pause, look, eval. `--interactive` is a prompt for people. GDScript, Godot 4.3 and newer; conditions and expressions from 4.4. ([more](docs/reference.md#debug-breakpoints-stepping-and-variables), #349)
- **`godot_perf` names the functions that take the time**: when something is slow, a second run with Godot's script profiler gives ms per frame, calls and share per GDScript function, and a slow frame names the function behind it. ([more](docs/reference.md#which-function-takes-the-time), #349)
- **`godotwright setup`**: one command that adds the MCP server for every coding agent in use, in the file each one reads: 14 agents, `AGENTS.md` for any other, and the lines to paste for Windsurf, Cline, Zed and LM Studio. ([more](docs/reference.md#install-in-your-coding-agent-mcp), #349)

### Changed

- `api/assign-to-constant` also reports `self.X = ...` and `Other.X = ...` when `X` is a constant of that class. Thanks to @gurinderpreetbrraich-cyber (#347).

### Fixed

- The MCP server ends when its client closes the connection while a debugged game stands still, and the weekly Learn run no longer fails in its own tests. (#349)
- `godotwright ... | head` ends quietly. It printed a Node stack trace (`write EPIPE`) when the reader closed the pipe first.


