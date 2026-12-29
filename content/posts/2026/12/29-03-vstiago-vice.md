---
title: vice Codegen & Size Guard
date: 2026-12-29 03:58:01 +00:00
tags:
  - vstiago
  - GitHub Actions
draft: false
repo: https://github.com/vstiago/vice
marketplace: https://github.com/marketplace/actions/vice-codegen-size-guard
version: v0.9.2
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The GitHub Action **vice** automates the integration of a local Compiler Explorer directly into Vim and Neovim on Windows and Linux. It solves the problem of manually compiling code locally without relying on web APIs or third-party Python dependencies, providing a fast and efficient development experience with features like live compilation, optimization remarks, and context-sensitive views for various compilers and languages.
---


Version updated for **https://github.com/vstiago/vice** to version **v0.9.2**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vice-codegen-size-guard) to find the latest changes.

## Action Summary

The GitHub Action **vice** automates the integration of a local Compiler Explorer directly into Vim and Neovim on Windows and Linux. It solves the problem of manually compiling code locally without relying on web APIs or third-party Python dependencies, providing a fast and efficient development experience with features like live compilation, optimization remarks, and context-sensitive views for various compilers and languages.

## What's Changed

### Added & Changed
- **VS Code Marketplace Presentation & Docs (#395)**:
  - Added 256×256 PNG extension icon (`editors/vscode/images/icon.png`), dark TokyoNight `galleryBanner`, and Marketplace search `keywords` to `editors/vscode/package.json`.
  - Added VS Code live-sync and side-by-side compare showcase screenshots (`docs/assets/vscode-live-sync.png`, `docs/assets/vscode-compare.png`) and a **Quick Start** guide to `editors/vscode/README.md`.

### Fixed
- **Language-Safe Auto Compiler Resolution (#395)**:
  - Prevented `CompilerRegistry.resolve("auto")` from silently falling back to an unrelated language compiler (such as Clang C++ on a JavaScript file) when the language's own toolchain is missing from `PATH`.
  - Improved `compiler_not_found` diagnostics to name the inferred language and checked adapter(s).



