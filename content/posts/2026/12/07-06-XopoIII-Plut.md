---
title: GuardBlox Luau Security Scanner
date: 2026-12-07 06:46:21 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/guardblox-luau-security-scanner
version: v2.14.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Plut is a security analysis tool for Luau and Roblox projects that resolves run contexts, parses Lua with `full_moon`, runs 58 built-in rules to identify server/client/shared dependencies, and reports where client-controlled values reach operations trusted by the server. It provides human-readable, JSON, SARIF, Markdown, and SVG outputs, supports a baseline file, and can analyze plain Luau projects, Roblox Studio sessions, and place files.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.14.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardblox-luau-security-scanner) to find the latest changes.

## Action Summary

Plut is a security analysis tool for Luau and Roblox projects that resolves run contexts, parses Lua with `full_moon`, runs 58 built-in rules to identify server/client/shared dependencies, and reports where client-controlled values reach operations trusted by the server. It provides human-readable, JSON, SARIF, Markdown, and SVG outputs, supports a baseline file, and can analyze plain Luau projects, Roblox Studio sessions, and place files.

## What's Changed

### Added

- Compiled output is analyzed: a roblox-ts project and a Haxe for Roblox project ship
  as examples, with tests on the generated Luau and a compiled-output guide.

### Changed

- `GB118` is on by default. It passed its 31-project corpus and produced no findings on
  the full precision corpus with every rule enabled.
- `GB101` follows a server event stored in a local:
  `local signal = Remote.OnServerEvent` then `signal:Connect(...)`.

### Fixed

- The `GB101` message names the client value, not the write target, when a compound
  write expands (`coins.Value = coins.Value - price` reported `coins`).
