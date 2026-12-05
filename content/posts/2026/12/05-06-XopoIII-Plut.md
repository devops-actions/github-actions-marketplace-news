---
title: GuardBlox Luau Security Scanner
date: 2026-12-05 06:33:59 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/guardblox-luau-security-scanner
version: v2.1.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Plut is a security analysis tool for Luau and Roblox projects that identifies potential vulnerabilities related to the trust boundary. It helps developers understand which parts of their code are exposed to client-controlled inputs by analyzing Rojo project files, detecting unsafe operations performed on server scripts.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardblox-luau-security-scanner) to find the latest changes.

## Action Summary

Plut is a security analysis tool for Luau and Roblox projects that identifies potential vulnerabilities related to the trust boundary. It helps developers understand which parts of their code are exposed to client-controlled inputs by analyzing Rojo project files, detecting unsafe operations performed on server scripts.

## What's Changed

A patch release for the post-2.1.0 precision fixes and the remaining handler-resolution and closure limits.


### Added

- `GB117` resolves a handler in a nested table path (`Module.Handlers.onHorn`,
  `localHandlers.Group.onHorn`).
- `GB118` follows a closure stored in a local (`local destroy = function() ... end;
  destroy()`) and a local function called later.

### Fixed

- A property write of a selected value no longer marks the container as client-selected:
  `part.CFrame = template.CFrame; part:Destroy()` is quiet. A wider scan of 46 public
  projects now reports no GB118 or GB117 findings.
