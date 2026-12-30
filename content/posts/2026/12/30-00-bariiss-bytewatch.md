---
title: Bytewatch network usage
date: 2026-12-30 00:05:28 +00:00
tags:
  - bariiss
  - GitHub Actions
draft: false
repo: https://github.com/bariiss/bytewatch
marketplace: https://github.com/marketplace/actions/bytewatch-network-usage
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Bytewatch is a network usage monitoring tool that provides real-time insights into app traffic on macOS, Linux, and Windows. It shows download, upload, and session total speeds, sorts apps by different metrics, identifies the source of app connections, tracks countries and networks, and offers detailed quality and port views. The action can also monitor pull requests to identify network usage changes during builds.
---


Version updated for **https://github.com/bariiss/bytewatch** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/bytewatch-network-usage) to find the latest changes.

## Action Summary

Bytewatch is a network usage monitoring tool that provides real-time insights into app traffic on macOS, Linux, and Windows. It shows download, upload, and session total speeds, sorts apps by different metrics, identifies the source of app connections, tracks countries and networks, and offers detailed quality and port views. The action can also monitor pull requests to identify network usage changes during builds.

## What's Changed

Three new things, and a fix for the menu.

- **Calls**: during a call in Teams, Zoom, Meet, FaceTime and others, the Quality view and an alert say what makes it stutter, such as "Your call in Teams may stutter. Photos fills your upload."
- **Who made a program**: who signed it on macOS and Windows, or its package on Linux. Programs that nobody vouches for get a mark on their icon.
- **Suspicious connections**: a mark for connections without encryption, and an alert when an app reaches a new country. The alert learns for the first three days that an app is used, and is off until you turn it on.
- **Fixed**: the menu in the menu bar (macOS) and in the notification area (Windows) now shows new speeds while it is open.
- **Fixed**: a process that turns into another program gets its new name. Before, a program in a container could keep the name `runc`.

Assistants also learn who made a program, which app has a call and which connections can be read on the way.

