---
title: Bytewatch network usage
date: 2026-12-30 09:56:17 +00:00
tags:
  - bariiss
  - GitHub Actions
draft: false
repo: https://github.com/bariiss/bytewatch
marketplace: https://github.com/marketplace/actions/bytewatch-network-usage
version: v0.9.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Bytewatch is an open-source macOS, Linux, and Windows application that tracks network usage by apps. It provides real-time download/upload speed, detailed session breakdowns including countries and networks, and alerts for unusual activity. The action allows developers to monitor their build downloads in pull requests using GitHub Actions.
---


Version updated for **https://github.com/bariiss/bytewatch** to version **v0.9.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bytewatch-network-usage) to find the latest changes.

## Action Summary

Bytewatch is an open-source macOS, Linux, and Windows application that tracks network usage by apps. It provides real-time download/upload speed, detailed session breakdowns including countries and networks, and alerts for unusual activity. The action allows developers to monitor their build downloads in pull requests using GitHub Actions.

## What's Changed

A calmer list.

- **Sorted by session total**: the list starts with what used the most data. Each view remembers how you sorted it while Bytewatch is open.
- **One row per program**: a tool that was started in several ways is one row now. Click the number next to its name to list them, each with its own numbers. The menu and the small window add them up too.
- **Easier to read**: quiet apps show a dash instead of zeros, the labels for the VPN and for unsigned programs are less loud, and wide windows show larger charts.
- **Explains itself**: point at a round button to read its name, or at an app with a mark on its icon to read the reason at the bottom.
- A house marks devices in your local network, where there was an empty box.
- **Fixed**: tools that update themselves while they run keep their name. Before, they could show up as `tool.1798524415706177000.old`.
- **Fixed**: the way back from an app leads to the same place of the list.

**Full changelog**: https://github.com/bariiss/bytewatch/compare/v0.9.0...v0.9.1

