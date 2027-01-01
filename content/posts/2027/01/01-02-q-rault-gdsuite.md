---
title: GDSuite
date: 2027-01-01 02:30:16 +00:00
tags:
  - q-rault
  - GitHub Actions
draft: false
repo: https://github.com/q-rault/gdsuite
marketplace: https://github.com/marketplace/actions/gdsuite
version: v0.23.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action automates the testing and checking of a Godot 4.6-4.8 project using GDSuite tools, including formatting, linting, compile checks, code health, running tests, and generating SARIF reports. It installs Godot and GDSuite in the Actions cache and runs them to identify and report issues on pull requests.
---


Version updated for **https://github.com/q-rault/gdsuite** to version **v0.23.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gdsuite) to find the latest changes.

## Action Summary

The GitHub Action automates the testing and checking of a Godot 4.6-4.8 project using GDSuite tools, including formatting, linting, compile checks, code health, running tests, and generating SARIF reports. It installs Godot and GDSuite in the Actions cache and runs them to identify and report issues on pull requests.

## What's Changed

## What's Changed
* Docs and Asset Store: the editor screenshots, taken again by @q-rault in https://github.com/q-rault/gdsuite/pull/228
* Store README: the texts to paste in code blocks by @q-rault in https://github.com/q-rault/gdsuite/pull/229
* Document why GDSuite exists by @q-rault in https://github.com/q-rault/gdsuite/pull/230
* Add GDScript completion and go to definition by @q-rault in https://github.com/q-rault/gdsuite/pull/231
* Keep GDScript completion inside its lexical scope at EOF by @q-rault in https://github.com/q-rault/gdsuite/pull/233
* Store README: Rename Symbol also works on Godot 4.6 and 4.7 by @q-rault in https://github.com/q-rault/gdsuite/pull/234
* Rename a node in the scripts that reach it by @q-rault in https://github.com/q-rault/gdsuite/pull/236
* Follow a node that goes under another parent in the scripts by @q-rault in https://github.com/q-rault/gdsuite/pull/238
* Add GDSuite Workbench, an editor for Godot projects on macOS by @q-rault in https://github.com/q-rault/gdsuite/pull/240
* Add groups, handles, a preview sun and drawn presets to Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/241
* Animate sprites, cut textures, and set the text, density and colors in Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/242
* Draw lines, move, copy and scatter tiles in Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/244
* Play, shape and convert 2D particles in Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/245
* Resize sprites, controls and regions by their handles in Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/246
* Skip CI runs that have nothing new to test by @q-rault in https://github.com/q-rault/gdsuite/pull/248
* Change types, roots, branches and names in the scene tree of Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/247
* Do not rerun a run that a newer push replaces by @q-rault in https://github.com/q-rault/gdsuite/pull/249
* Cut the waits agents hit when working on GDSuite by @q-rault in https://github.com/q-rault/gdsuite/pull/250
* Tell agents how to avoid hung runs, failed inline edits and CI waits by @q-rault in https://github.com/q-rault/gdsuite/pull/251
* Stop Workbench's tests from taking the focus, and speed up its first build by @q-rault in https://github.com/q-rault/gdsuite/pull/252
* Run Workbench without a window, for its tests and from the command line by @q-rault in https://github.com/q-rault/gdsuite/pull/253
* Let Workbench's end-to-end tests reuse Godot's import between runs by @q-rault in https://github.com/q-rault/gdsuite/pull/254
* Keep Workbench's Godot preview out of the Dock while it starts by @q-rault in https://github.com/q-rault/gdsuite/pull/256
* Check Workbench's layout automatically by @q-rault in https://github.com/q-rault/gdsuite/pull/259
* Wait for Godot's selection in Workbench's external test by @q-rault in https://github.com/q-rault/gdsuite/pull/260
* Apply every action of Workbench to the node selected last by @q-rault in https://github.com/q-rault/gdsuite/pull/255
* Remove the selection race from Workbench's known limits by @q-rault in https://github.com/q-rault/gdsuite/pull/262
* Bring Workbench's hidden and cut controls back in reach by @q-rault in https://github.com/q-rault/gdsuite/pull/264
* Run Workbench's end-to-end suite in half the time by @q-rault in https://github.com/q-rault/gdsuite/pull/265
* Close the ways a Workbench check can give a wrong result by @q-rault in https://github.com/q-rault/gdsuite/pull/269
* Count Workbench's Clippy warnings when Cargo colours its output by @q-rault in https://github.com/q-rault/gdsuite/pull/270
* Put what Workbench asks of macOS behind modules by @q-rault in https://github.com/q-rault/gdsuite/pull/263
* Use Ctrl for Workbench's shortcuts outside macOS by @q-rault in https://github.com/q-rault/gdsuite/pull/266
* Let the Workbench's end-to-end tests run on Linux without a window by @q-rault in https://github.com/q-rault/gdsuite/pull/271
* Fix the keys that Workbench misreads on Windows by @q-rault in https://github.com/q-rault/gdsuite/pull/272
* Clear the last 13 known layout problems of Workbench by @q-rault in https://github.com/q-rault/gdsuite/pull/268
* Run Workbench's end-to-end tests on Linux for every pull request by @q-rault in https://github.com/q-rault/gdsuite/pull/273
* Let a push leave Workbench's Linux jobs running, and fail once per run by @q-rault in https://github.com/q-rault/gdsuite/pull/274
* Build Workbench on Windows and run its end-to-end tests there without a window by @q-rault in https://github.com/q-rault/gdsuite/pull/277
* Let the accents of AltGr combine in Workbench's fields on Windows by @q-rault in https://github.com/q-rault/gdsuite/pull/278
* Keep every button of Workbench's narrow panels whole, and check it by @q-rault in https://github.com/q-rault/gdsuite/pull/279
* Name Workbench controls for session and layout checks by @q-rault in https://github.com/q-rault/gdsuite/pull/280
* Publish GDSuite and Workbench docs with their releases by @q-rault in https://github.com/q-rault/gdsuite/pull/281
* Shorten Workbench and Windows CI feedback by @q-rault in https://github.com/q-rault/gdsuite/pull/282
* Give Workbench native release tests time to finish by @q-rault in https://github.com/q-rault/gdsuite/pull/283
* Fix Workbench session, transform and tooltip checks on macOS by @q-rault in https://github.com/q-rault/gdsuite/pull/286
* Update how close gdanalyzer is to Godot by @q-rault in https://github.com/q-rault/gdsuite/pull/284
* Fix false shadowing warnings on `free` and virtual methods in `--fast` by @q-rault in https://github.com/q-rault/gdsuite/pull/287
* Bump changed workspace crates so the 0.23.1 release can publish by @q-rault in https://github.com/q-rault/gdsuite/pull/291
* Bump changed workspace crates in Cut release by @q-rault in https://github.com/q-rault/gdsuite/pull/292
* release: v0.23.1 by @github-actions[bot] in https://github.com/q-rault/gdsuite/pull/294


**Full Changelog**: https://github.com/q-rault/gdsuite/compare/v0.23.0...v0.23.1
