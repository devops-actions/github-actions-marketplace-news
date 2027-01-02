---
title: "cspell-rs"
date: 2027-01-02 10:25:07 +00:00
tags:
  - "tranhuuhuy297"
  - GitHub Actions
draft: false
repo: "https://github.com/tranhuuhuy297/cspell-rs"
marketplace: "https://github.com/marketplace/actions/cspell-rs"
version: "v0.1.2"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action, cspell-rs, provides a spell checker in Rust that reads and processes an existing `cspell.json` configuration file to check spelling errors. It automates tasks such as checking files, listing dictionaries, generating suggestions for words, showing trace information, and running language servers. The action is independent and not endorsed by the original cSpell project authors."
---


Version updated for **https://github.com/tranhuuhuy297/cspell-rs** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cspell-rs) to find the latest changes.

## Action Summary

This GitHub Action, cspell-rs, provides a spell checker in Rust that reads and processes an existing `cspell.json` configuration file to check spelling errors. It automates tasks such as checking files, listing dictionaries, generating suggestions for words, showing trace information, and running language servers. The action is independent and not endorsed by the original cSpell project authors.

## What's Changed

**New: an action for GitHub.** It checks the spelling in a workflow and marks the unknown words in pull requests, without Node.js:

```yaml
- uses: actions/checkout@v7
- uses: tranhuuhuy297/cspell-rs@v0
```

See [the README](https://github.com/tranhuuhuy297/cspell-rs#in-ci) for its inputs.

The program and the extension for VS Code are the same as in 0.1.1; there is no need to update them.

## Download

| System | Program | Extension for VS Code |
| --- | --- | --- |
| macOS, Apple Silicon | `cspell-rs-aarch64-apple-darwin.tar.gz` | `cspell-rs-darwin-arm64-0.1.2.vsix` |
| macOS, Intel | `cspell-rs-x86_64-apple-darwin.tar.gz` | `cspell-rs-darwin-x64-0.1.2.vsix` |
| Linux, x64 | `cspell-rs-x86_64-unknown-linux-musl.tar.gz` | `cspell-rs-linux-x64-0.1.2.vsix` |
| Linux, ARM64 | `cspell-rs-aarch64-unknown-linux-musl.tar.gz` | `cspell-rs-linux-arm64-0.1.2.vsix` |
| Windows, x64 | `cspell-rs-x86_64-pc-windows-msvc.zip` | `cspell-rs-win32-x64-0.1.2.vsix` |
| Windows, ARM64 | `cspell-rs-aarch64-pc-windows-msvc.zip` | `cspell-rs-win32-arm64-0.1.2.vsix` |

Unpack the program and run `cspell-rs .` in your project. Install the extension with `code --install-extension <file>`; it has the program inside.

The programs are not signed, so macOS and Windows may block a file downloaded with a browser. Check it against `SHA256SUMS`, then allow it on macOS with `xattr -d com.apple.quarantine cspell-rs`.

The test suite ran on all six systems.

