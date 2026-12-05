---
title: GuardBlox Luau Security Scanner
date: 2026-12-05 14:18:10 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/guardblox-luau-security-scanner
version: v2.10.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  Plut is a security analysis tool designed to identify and report potential vulnerabilities in Luau and Roblox projects. It automatically detects which scripts run on the server, client, or shared, and identifies where values controlled by the client can reach operations trusted by the server. The tool uses a comprehensive pipeline that includes Rojo project models, run contexts, parsing, rules, and output formats to provide a detailed analysis of security risks in Lua projects. It is built as a standalone utility and supports various targets, including plain Luau, LuneBlox, and Lute, with support for custom rules written in Lua.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardblox-luau-security-scanner) to find the latest changes.

## Action Summary

**Summary:**

Plut is a security analysis tool designed to identify and report potential vulnerabilities in Luau and Roblox projects. It automatically detects which scripts run on the server, client, or shared, and identifies where values controlled by the client can reach operations trusted by the server. The tool uses a comprehensive pipeline that includes Rojo project models, run contexts, parsing, rules, and output formats to provide a detailed analysis of security risks in Lua projects. It is built as a standalone utility and supports various targets, including plain Luau, LuneBlox, and Lute, with support for custom rules written in Lua.

## What's Changed

Semantics overrides and report metadata.

### Added

- `[semantics.luneblox]` and `[semantics.lute]` add sources, source calls, command, path,
  URL and log sinks, and sanitizers to the built-in tables.
- `Finding` now carries `namespace` (`gb`, `luneblox`, `lute`, `custom`) and `targets` in
  JSON and SARIF.
- `Rule::check_with` passes the project semantics to a rule without changing the plain
  `check` API.

### Changed

- `TargetMask` lives in `plut-core` and is re-exported by `plut-rules`.
- `plut trace` prints the effective semantics table, including overrides.
