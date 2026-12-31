---
title: ZPL Printer Emulator
date: 2026-12-31 02:39:23 +00:00
tags:
  - sshaizkhan
  - GitHub Actions
draft: false
repo: https://github.com/sshaizkhan/zpl-printer-emulator
marketplace: https://github.com/marketplace/actions/zpl-printer-emulator
version: v6.17.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The ZPL Printer Emulator is a virtual Zebra printer that simulates printing labels on screen. It supports ZPL II, can handle print faults like paper out or head open, and provides detailed diagnostics to help developers test label printing applications without using a physical printer. The tool is available as a web app, desktop app, VS Code extension, and Docker image.
---


Version updated for **https://github.com/sshaizkhan/zpl-printer-emulator** to version **v6.17.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zpl-printer-emulator) to find the latest changes.

## Action Summary

The ZPL Printer Emulator is a virtual Zebra printer that simulates printing labels on screen. It supports ZPL II, can handle print faults like paper out or head open, and provides detailed diagnostics to help developers test label printing applications without using a physical printer. The tool is available as a web app, desktop app, VS Code extension, and Docker image.

## What's Changed

### Fixed
- A printer on a busy TCP connection handles complete labels and replies after half a second even when the next field arrives a few letters at a time.
- An HTTP `POST` to the printer port only needs room in the queue for its labels. Headers and chunk sizes could cause a connection reset. A label that exceeds the byte limit now gets a 507 response. Its `refused` also counts the labels after it, which are not printed either.

