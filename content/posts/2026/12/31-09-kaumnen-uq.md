---
title: Setup uq
date: 2026-12-31 09:28:38 +00:00
tags:
  - kaumnen
  - GitHub Actions
draft: false
repo: https://github.com/kaumnen/uq
marketplace: https://github.com/marketplace/actions/setup-uq
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `uq` GitHub Action simplifies file processing tasks such as querying, editing, merging, and converting YAML, JSON, XML, TOML, and other formats. It ensures that only modified lines are changed while keeping comments, anchors, and the order of keys intact. The action is fast, with a 3 MB binary for Linux/Arm64 and macOS, providing a lightweight solution for handling various file types efficiently.
---


Version updated for **https://github.com/kaumnen/uq** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-uq) to find the latest changes.

## Action Summary

The `uq` GitHub Action simplifies file processing tasks such as querying, editing, merging, and converting YAML, JSON, XML, TOML, and other formats. It ensures that only modified lines are changed while keeping comments, anchors, and the order of keys intact. The action is fast, with a 3 MB binary for Linux/Arm64 and macOS, providing a lightweight solution for handling various file types efficiently.

## What's Changed

two results are different from 0.4.0:

- looking for a key or item that isn't there no longer adds it. `select(.list[4] == null)` with `-i` filled up the list in the file before
- a name before a `:` in a new map is always a key: `{kind: .kind}` gives `kind: Pod`, before it was `map: Pod`. Use `{(kind): .x}` to run the operator

new:

- [tab completion](https://uq.kaumnen.com/docs/completion/) for bash, zsh, fish and PowerShell. Homebrew sets it up by itself
- [`uq mcp`](https://uq.kaumnen.com/docs/mcp/) works on Windows
- time zones work on systems that have none, like Windows
- short maps and more words from jq: `{a, b}`, `{$x}`, `{name: .x}`, `empty`, `objects`, `arrays`, `strings`, `numbers` and the other types. For words that uq doesn't have, like `gsub`, the error says what to write
- UTF-16 files can be read in all formats but NestedText, `-i` keeps them in UTF-16
- comments from all formats are kept in TOML, JSON, HCL, Lua, XML and properties files
- `uq mcp` reads all documents of a file at once

`-i` and YAML with anchors, aliases and comments:

- when an anchor is deleted, renamed or moved below its aliases, these get its value
- comments, anchors and tags no longer end up in places where the file can't be read any more, also without `-i`
- edits that would leave a file with broken aliases or merges are refused, and the file stays as it is

fixes:

- `-i` keeps the `---` between documents when an expression makes a new map from each
- `-i` keeps the `=` of new and renamed keys in line in TOML and INI files, only where the others are
- a new map keeps all keys of its values, also those that replace a merged one
- no crash with a key that is there twice in a TOML inline table, or with an alias inside of its own anchor
- comments behind an XML element are all kept
- `line` and `column` are right for an empty document at the end of a file

**Full Changelog**: https://github.com/kaumnen/uq/compare/v0.4.0...v0.5.0

