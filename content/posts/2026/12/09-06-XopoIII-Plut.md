---
title: Plut Luau Security Scanner
date: 2026-12-09 06:49:37 +00:00
tags:
  - XopoIII
  - GitHub Actions
draft: false
repo: https://github.com/XopoIII/Plut
marketplace: https://github.com/marketplace/actions/plut-luau-security-scanner
version: v2.16.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Plut is a security analysis tool for Luau and Roblox projects that identifies potential vulnerabilities by analyzing the run context of scripts (server, client, shared) and detecting where client-controlled values can reach server trust. It uses built-in rules to report issues such as memory safety problems related to RemoteEvent handlers.
---


Version updated for **https://github.com/XopoIII/Plut** to version **v2.16.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/plut-luau-security-scanner) to find the latest changes.

## Action Summary

Plut is a security analysis tool for Luau and Roblox projects that identifies potential vulnerabilities by analyzing the run context of scripts (server, client, shared) and detecting where client-controlled values can reach server trust. It uses built-in rules to report issues such as memory safety problems related to RemoteEvent handlers.

## What's Changed

### Fixed

- The composite action metadata parses for GitHub Marketplace: the description no
  longer contains an unquoted `: `, which made the "Release Action" section disappear.
