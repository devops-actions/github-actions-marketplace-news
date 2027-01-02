---
title: "ZPL Printer Emulator"
date: 2027-01-02 02:02:41 +00:00
tags:
  - "sshaizkhan"
  - GitHub Actions
draft: false
repo: "https://github.com/sshaizkhan/zpl-printer-emulator"
marketplace: "https://github.com/marketplace/actions/zpl-printer-emulator"
version: "v6.18.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The ZPL Printer Emulator is a free open-source virtual Zebra printer that simulates printer operations. It listens on port 9100, renders ZPL II labels, responds to commands, manages paper rolls, and provides diagnostics to troubleshoot label printing issues. Users can develop and test label printing in various environments without needing a physical printer."
---


Version updated for **https://github.com/sshaizkhan/zpl-printer-emulator** to version **v6.18.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zpl-printer-emulator) to find the latest changes.

## Action Summary

The ZPL Printer Emulator is a free open-source virtual Zebra printer that simulates printer operations. It listens on port 9100, renders ZPL II labels, responds to commands, manages paper rolls, and provides diagnostics to troubleshoot label printing issues. Users can develop and test label printing in various environments without needing a physical printer.

## What's Changed

### Added
- [MCP server](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.18.0/docs/mcp.md): agents such as Claude Code, Codex, or those in VS Code and Cursor can check and correct a label file with the emulator in one call, offline, or write new ones from a [short layout](https://github.com/sshaizkhan/zpl-printer-emulator/blob/v6.18.0/docs/layout.md), which takes about a fifth of the text of the same ZPL, also for a whole table of labels. It also finds texts that are printed over each other or over lines. Tools that draw, scan and compare labels, virtual printers and tools for templates can be turned on. It is not on npm yet, so build it from the source code.
- The check finds texts that cannot be seen, such as black on a black box, and names such as `HX_4D20` in a field with `^FH`, where `_4D` prints as `M`.

### Fixed
- A text in `^FB` that is about as wide as its block is divided where a printer does so, and stays in the block. It could be printed in one line that began left of the block. Lines that are centred or justified to the right only count the space after them where there is one and where it fits.

