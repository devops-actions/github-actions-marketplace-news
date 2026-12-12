---
title: Plut Luau Security Scanner
date: 2026-12-12 22:32:58 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/plut-luau-security-scanner
version: v2.18.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Plut is a static security analyzer for Luau and Roblox projects. It identifies potential security issues in client-controlled data flow, ensuring server writes only trusted values. Plut helps developers understand and mitigate vulnerabilities by providing detailed reports on how client inputs can affect server state, including warnings and recommendations for fixing issues.**
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.18.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/plut-luau-security-scanner) to find the latest changes.

## Action Summary

**Plut is a static security analyzer for Luau and Roblox projects. It identifies potential security issues in client-controlled data flow, ensuring server writes only trusted values. Plut helps developers understand and mitigate vulnerabilities by providing detailed reports on how client inputs can affect server state, including warnings and recommendations for fixing issues.**

## What's Changed

### Added

- The human output is coloured on a terminal: findings, the summary line, `--list-rules`,
  `--explain`, `--print-context`, `plut trace`, `plut metrics` and the `plut rules`
  tools share one Plut-blue visual language. The palette follows the terminal's colour
  depth, darkens on a light background, and leaves a pipe, a log file or `NO_COLOR`
  without escape codes; the Windows console is adapted to natively, including consoles
  without ANSI support.
- `plut trace --no-generate` skips `rojo sourcemap` and uses only what is on disk, like
  the other commands that read a project.
- The README and the quick start show a recorded CLI demo of the bundled vulnerable shop.
