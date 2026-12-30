---
title: droast — Dockerfile linter
date: 2026-12-30 18:15:23 +00:00
tags:
  - immanuwell
  - GitHub Actions
draft: false
repo: https://github.com/immanuwell/dockerfile-roast
marketplace: https://github.com/marketplace/actions/droast-dockerfile-linter
version: 1.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `droast` is a Dockerfile linter that helps catch bad practices and provides clear feedback, focusing on best practices in production environments. It supports various features such as parsing heredocs, handling BuildKit flags, and providing linting for Windows paths and PowerShell scripts. The action automates the process of identifying potential issues in Dockerfiles, helping developers maintain clean and efficient container configurations.
---


Version updated for **https://github.com/immanuwell/dockerfile-roast** to version **1.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/droast-dockerfile-linter) to find the latest changes.

## Action Summary

`droast` is a Dockerfile linter that helps catch bad practices and provides clear feedback, focusing on best practices in production environments. It supports various features such as parsing heredocs, handling BuildKit flags, and providing linting for Windows paths and PowerShell scripts. The action automates the process of identifying potential issues in Dockerfiles, helping developers maintain clean and efficient container configurations.

## What's Changed

## Editor support from source

Build one local droast executable with `cargo install --path . --locked`. VS Code can load the extension from the checkout or install a locally built VSIX. Zed can load the repository's dev extension, Neovim can load the plugin directly from source, and other LSP clients can start `droast lsp` for live Dockerfile diagnostics.

[Editor setup](https://github.com/immanuwell/dockerfile-roast/blob/1.12.0/DOCS.md#editor-integrations)

## Bug fixes

- DF096 recognizes Docker ignore allowlists and checks the order of exclusions and common exceptions. It also flags coverage gaps such as protecting a single named key. Thanks to @zewelor in #76.

[Full changelog](https://github.com/immanuwell/dockerfile-roast/compare/1.11.0...1.12.0)

## Additional downloads

- **VS Code**. Download the `.vsix` for your platform from Assets and choose **Install from VSIX** in the Extensions view, or run `code --install-extension <file.vsix>`.
- **Wasmer**. Download `droast-1.12.0.webc` from Assets and run `wasmer run ./droast-1.12.0.webc -- --version`.

