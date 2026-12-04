---
title: GuardBlox Luau Security Scanner
date: 2026-12-04 22:30:40 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/guardblox-luau-security-scanner
version: v2.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Plut is a security analysis tool for Luau and Roblox projects that identifies potential security vulnerabilities in Rojo projects. It analyzes which scripts run on the server, client, or shared codebase and reports where a value from the client can reach an operation trusted by the server. The tool provides detailed output formats including human-readable, JSON, and SARIF files, as well as fixes suggestions for identified vulnerabilities.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardblox-luau-security-scanner) to find the latest changes.

## Action Summary

Plut is a security analysis tool for Luau and Roblox projects that identifies potential security vulnerabilities in Rojo projects. It analyzes which scripts run on the server, client, or shared codebase and reports where a value from the client can reach an operation trusted by the server. The tool provides detailed output formats including human-readable, JSON, and SARIF files, as well as fixes suggestions for identified vulnerabilities.

## What's Changed

Plut 2.0 is the first tagged release under the Plut name. The rule behavior and defaults
are unchanged; the command, configuration, cache and crate names moved. `plut-core`
continued publishing through the rename, so 2.0.0 is the first complete set of crates.

### Breaking

| 1.x | 2.0 |
| --- | --- |
| `guardblox` binary | `plut` |
| `guardblox.toml` | `plut.toml` |
| `GUARDBLOX_ALL_RULES` | `PLUT_ALL_RULES` |
| `.guardblox/` cache | `.plut/` |
| `guardblox-*` crates | `plut-*` crates |
| `XopoIII/GuardBlox` action | `XopoIII/Plut` action |

The migration is a rename only: findings, rule IDs, exit codes, config keys and report
schemas keep their meaning. `GB117` and `GB118` remain opt-in.

### Added

- All seven crates are published from the same tag: `plut-syntax`, `plut-core`,
  `plut-taint`, `plut-report`, `plut-rules`, `plut-metrics` and `plut-cli`.
- Every crate ships a `README.md`, so crates.io shows the description. The old
  `plut-core` 1.16.0 warning is historical and cannot be changed retroactively.
- `GB118` covers `WaitForChild`, `GetChildren`/`GetDescendants`, `Parent = nil`, helper
  modules, and a client-key index into a server table such as `Items.itemsLUT[uuid]`.
- The pinned GB118 public corpus with `BSheII/KatsCafe` as the first confirmed positive.

### Measurement

- GB118 public corpus: 18 projects, 1 positive with 2 findings, 11 negatives, 6 edges,
  0 mismatches.
- Vulnerable corpus: 9 of 9.
- Public corpus: GB118 has no findings on the 35 library-heavy projects.
- Place corpus: seven real place files, unchanged.
- Cross-module suite: 16 cases.
