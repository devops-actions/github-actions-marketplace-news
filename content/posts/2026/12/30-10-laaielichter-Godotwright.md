---
title: Godotwright receipt
date: 2026-12-30 10:51:50 +00:00
tags:
  - laaielichter
  - GitHub Actions
draft: false
repo: https://github.com/laaielichter/Godotwright
marketplace: https://github.com/marketplace/actions/godotwright-receipt
version: v0.20.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Godotwright automates various tasks related to developing and testing games using Godot 4, including code reviews, debugging, profiling, scene-aware Git merges, and model generation from code. It provides access to the official Godot 4 API offline, offering features like a scored GDScript review, headless tests, playtests, and 3D models from code without needing an editor plugin.
---


Version updated for **https://github.com/laaielichter/Godotwright** to version **v0.20.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/godotwright-receipt) to find the latest changes.

## Action Summary

Godotwright automates various tasks related to developing and testing games using Godot 4, including code reviews, debugging, profiling, scene-aware Git merges, and model generation from code. It provides access to the official Godot 4 API offline, offering features like a scored GDScript review, headless tests, playtests, and 3D models from code without needing an editor plugin.

## What's Changed

## 0.20.0 (more bugs found, more Godot 3 code moved)

Every new feature in this release was made by contributors. Thank you!

### New

- **Four new review rules, 178 in total.** Thanks to @SuNeK9!
  - `api/duplicate-dictionary-key`: the same key twice in a dictionary (#449).
  - `api/erase-while-iterating`: `erase()` or `remove_at()` on the array a loop goes over, which skips the next element (#382, #451).
  - `quality/await-in-process`: an `await` in `_process()` or `_physics_process()` that starts a new wait every frame (#380, #450).
  - `quality/integer-division`: `health / 2` where a float is expected, which drops the fraction (#383, #452).
- **`migrate` rewrites `intersect_ray(from, to, ...)`** to a Godot 4 ray query, in 2D and 3D, with the mask and the excluded RIDs in the right place. Thanks to @SuNeK9! (#350, #453)
- **`migrate` turns `$Tween.interpolate_property(...)` and `$Tween.start()` into `create_tween()`**, with tracks that run together kept together. What it cannot move safely stays, with a TO DO. Thanks to @SuNeK9! (#351, #454)
- **The README in French.** Thanks to @guilliannnn! (#448)


