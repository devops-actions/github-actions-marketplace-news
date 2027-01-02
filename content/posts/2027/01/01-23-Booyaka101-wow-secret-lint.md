---
title: "wow-secret-lint"
date: 2027-01-01 23:34:08 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/wow-secret-lint"
marketplace: "https://github.com/marketplace/actions/wow-secret-lint"
version: "v1.14.1"
dependentsNumber: "0"
actionType: "Node"
nodeVersion: "24"
actionSummary: "This GitHub Action performs static analysis on World of Warcraft (WoW) retail addons to detect and hard-fail any attempts to use Blizzard's secret-value API in an unauthorized manner. It helps developers maintain addon code that is consistent with Blizzard's intended usage guidelines, preventing potential issues such as Lua errors at runtime due to misuse of the secret values introduced in patches 12.0 and beyond."
---


Version updated for **https://github.com/Booyaka101/wow-secret-lint** to version **v1.14.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wow-secret-lint) to find the latest changes.

## Action Summary

This GitHub Action performs static analysis on World of Warcraft (WoW) retail addons to detect and hard-fail any attempts to use Blizzard's secret-value API in an unauthorized manner. It helps developers maintain addon code that is consistent with Blizzard's intended usage guidelines, preventing potential issues such as Lua errors at runtime due to misuse of the secret values introduced in patches 12.0 and beyond.

## What's Changed

### Fixed

- Enforced `SecretArguments` (`WSL006`) on `LuaColorCurveObject` and `LuaCurveObject` methods. Recorded `secretArguments` (`NotAllowed` and `AllowedWhenUntainted`) in `api.widgets` during snapshot indexing, tracked `C_CurveUtil.CreateColorCurve()` and `C_CurveUtil.CreateCurve()` receivers through `widgetOf` (locals, table fields, chained constructor calls, and cross-file bindings) across all patches, and resolved widget-method `secretArguments` on colon calls with a fallback for pre-refresh snapshots where flat `api.functions` keys collide across `LuaColorCurveObjectAPI` and `LuaCurveObjectAPI`.
- Removed the `curve-util-color-curve` autofix rewrite (`src/autofix.ts`). Blizzard marks `LuaColorCurveObject:Evaluate`, `EvaluateUnpacked`, and `AddPoint` as `AllowedWhenUntainted`, which caused ClearCombatText v0.5.0-beta.2 to error in game (#7, #8). Numeric threshold color ladders now fall back to scope-preserving `issecretvalue(...)` guards while boolean `C_CurveUtil.EvaluateColorFromBoolean` and `EvaluateColorValueFromBoolean` rewrites stay intact.

### Changed

- Synced `README.md` snapshot counts (`12.1.7` build `71586`, `10,676` functions), method-call limitation notes, `--fix` documentation, and test count (`406`).

### Note

- npm publishing is manual via the `publish.yml` Trusted Publishing workflow (`workflow_dispatch` with tag `v1.14.1`).

