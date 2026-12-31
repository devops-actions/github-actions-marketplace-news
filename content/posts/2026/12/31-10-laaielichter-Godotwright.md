---
title: Godotwright receipt
date: 2026-12-31 10:24:19 +00:00
tags:
  - laaielichter
  - GitHub Actions
draft: false
repo: https://github.com/laaielichter/Godotwright
marketplace: https://github.com/marketplace/actions/godotwright-receipt
version: v0.21.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Godotwright GitHub Action automates various tasks related to Godot 4 development, including generating documentation, running tests, and optimizing code. It provides tools like a real API offline interface, a GDScript review, a debugger and profiler without using the editor, headless testing, scene-aware Git merges, and 3D model generation from code.
---


Version updated for **https://github.com/laaielichter/Godotwright** to version **v0.21.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/godotwright-receipt) to find the latest changes.

## Action Summary

The Godotwright GitHub Action automates various tasks related to Godot 4 development, including generating documentation, running tests, and optimizing code. It provides tools like a real API offline interface, a GDScript review, a debugger and profiler without using the editor, headless testing, scene-aware Git merges, and 3D model generation from code.

## What's Changed

## 0.21.0 (stops at C# exceptions)

### New

- **`godot_debug` works for C# projects.** The game stops at an exception that leaves your own code, with the line, the variables, what was null and the callers. An exception your code catches does not stop it. It needs the free [netcoredbg](https://github.com/Samsung/netcoredbg/releases); breakpoints and stepping stay GDScript only for now. Thanks to @SuNeK9! (#359, #455)
- **`model identify` knows the common things in Punjabi.** Thanks to @gurinderpreetbrraich-cyber! (#221, #457)


