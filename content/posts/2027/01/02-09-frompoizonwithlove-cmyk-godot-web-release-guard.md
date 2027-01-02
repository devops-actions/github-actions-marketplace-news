---
title: "Godot Web Release Guard"
date: 2027-01-02 09:40:53 +00:00
tags:
  - "frompoizonwithlove-cmyk"
  - GitHub Actions
draft: false
repo: "https://github.com/frompoizonwithlove-cmyk/godot-web-release-guard"
marketplace: "https://github.com/marketplace/actions/godot-web-release-guard"
version: "v0.1.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "**Summary:**\n\nGodot Web Release Guard automates web release quality assurance by checking that saved game progress survives browser restarts and upgrades between different builds. It provides checks for save migration, release matrix testing, corruption preservation, restart recovery, profile isolation, runtime regressions, and release evidence. The tool is designed to ensure returning players' data integrity during web releases."
---


Version updated for **https://github.com/frompoizonwithlove-cmyk/godot-web-release-guard** to version **v0.1.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/godot-web-release-guard) to find the latest changes.

## Action Summary

**Summary:**

Godot Web Release Guard automates web release quality assurance by checking that saved game progress survives browser restarts and upgrades between different builds. It provides checks for save migration, release matrix testing, corruption preservation, restart recovery, profile isolation, runtime regressions, and release evidence. The tool is designed to ensure returning players' data integrity during web releases.

## What's Changed

# Godot Web Release Guard 0.1.1

A reproducible, local release gate for Godot Web games. Check that progress survives an upgrade and an actual browser restart before shipping.

## What's included
- One-command environment doctor, installable Python CLI and reusable GitHub Action.
- Strict migration identity and bounded stable expectations; independent release matrices with a single verdict.
- Native FileAccess/IndexedDB and localStorage persistence fixtures, including malformed-save upgrade checks and deliberate negative controls.
- Real mouse and emulated touch, responsive viewports, context runtime errors, and deterministic local Web asset serving.
- Offline Terminal HTML reports, structured JSON diffs, JUnit XML, screenshots and build manifests.

## Verified evidence
- 56 tests on Windows and Linux, installed CLI and source-only wheel allowlist: https://github.com/frompoizonwithlove-cmyk/godot-web-release-guard/actions/runs/53213345891
- Official Godot 4.8 Web export: 11 builds, five healthy matrix cases and three intentional failures detected: https://github.com/frompoizonwithlove-cmyk/godot-web-release-guard/actions/runs/53211284840
- GitHub Action matrix independently tested on Windows/Linux: https://github.com/frompoizonwithlove-cmyk/godot-web-release-guard/actions/runs/53213346013

## Scope
Godot Web builds in Chromium with QA-only adapters and synthetic saves. Android, PWA installation/offline updates, physical devices, other browsers, general bug discovery and security scanning are outside this release. No claim of external adoption or engine endorsement.

Installation: source checkout, Python 3.11+, Playwright Chromium; see README and usage guide. MIT license.
