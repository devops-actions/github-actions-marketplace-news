---
title: open-simulator
date: 2026-12-30 00:09:04 +00:00
tags:
  - delfrinandopranata
  - GitHub Actions
draft: false
repo: https://github.com/delfrinandopranata/open-simulator
marketplace: https://github.com/marketplace/actions/open-simulator
version: v1.140.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `open-simulator` GitHub Action is designed to automate the process of simulating user interactions with web applications on iOS, Android, and browsers. It provides a free tool that allows developers to test their applications without needing physical devices or servers, solving common problems related to testing cross-platform applications efficiently. The action supports various programming languages and tools like Claude Code, Codex, Gemini CLI, Cursor, VS Code, GitHub Copilot, and other MCP clients, making it versatile for different development environments.
---


Version updated for **https://github.com/delfrinandopranata/open-simulator** to version **v1.140.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/open-simulator) to find the latest changes.

## Action Summary

The `open-simulator` GitHub Action is designed to automate the process of simulating user interactions with web applications on iOS, Android, and browsers. It provides a free tool that allows developers to test their applications without needing physical devices or servers, solving common problems related to testing cross-platform applications efficiently. The action supports various programming languages and tools like Claude Code, Codex, Gemini CLI, Cursor, VS Code, GitHub Copilot, and other MCP clients, making it versatile for different development environments.

## What's Changed

## New

- Call a connected phone by its name, and choose by Android version (#328) (9ab3004)
- Find errors that phone apps only write to their log, with assertNoErrors (#323) (7c79f85)

## Compatibility

Compatible with earlier 1.x versions.

Worth checking when you upgrade:

- `check` in an Android or iPhone app now also fails when the app logged an error. `check: { without: [assertNoErrors] }` leaves that out.

Android, Chrome, Firefox and WebKit are tested before every release. iOS is tested every week and when its code changes.

## Install

```bash
npx -y github:delfrinandopranata/open-simulator#v1.140.0 --version
```

[All changes since v1.139.0](https://github.com/delfrinandopranata/open-simulator/compare/v1.139.0...v1.140.0)

Built from 7c79f85604643b88b3e84eea045065e14e3ae408. [Tests of this exact package](https://github.com/delfrinandopranata/open-simulator/actions/runs/52581636046).

SHA-256 of the package: `439768488612548cfe04da87f8ef66235a7fae50722774807e6ec830be57a1db`

<!-- open-simulator-source: 7c79f85604643b88b3e84eea045065e14e3ae408 -->

