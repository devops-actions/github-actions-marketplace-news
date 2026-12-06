---
title: GuardBlox Luau Security Scanner
date: 2026-12-06 06:22:17 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/guardblox-luau-security-scanner
version: v2.13.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, Plut, analyzes Luau and Roblox projects to identify potential security vulnerabilities by analyzing the execution flow between server-side and client-side scripts. It helps in detecting if a value controlled by the client reaches an operation trusted by the server, which can be exploited. The action provides comprehensive reports on the trust boundaries of different script files within the project.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.13.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/guardblox-luau-security-scanner) to find the latest changes.

## Action Summary

This GitHub Action, Plut, analyzes Luau and Roblox projects to identify potential security vulnerabilities by analyzing the execution flow between server-side and client-side scripts. It helps in detecting if a value controlled by the client reaches an operation trusted by the server, which can be exploited. The action provides comprehensive reports on the trust boundaries of different script files within the project.

## What's Changed

### Fixed

- A suppression comment reads only rule IDs: prose beside an ID no longer breaks it
  (`-- plut-ignore-file GB401: reviewed` used to match nothing), a reason may follow
  the IDs after `--`, and prose without an ID suppresses nothing instead of every rule.
