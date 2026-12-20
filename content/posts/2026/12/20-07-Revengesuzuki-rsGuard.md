---
title: rsGuard
date: 2026-12-20 07:03:35 +00:00
tags:
  - Revengesuzuki
  - GitHub Actions
draft: false
repo: https://github.com/Revengesuzuki/rsGuard
marketplace: https://github.com/marketplace/actions/rsguard
version: v0.2.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  rsGuard is a tool designed to detect and prevent the spread of malicious code disguised as bug fixes in GitHub repositories. It identifies suspicious comments with high points, flags them as either "suspicious" or "malicious," and hides them. rsGuard operates by analyzing fixed rules without relying on AI services, making it efficient and secure for users who maintain or read repositories. The tool is available as a GitHub Action, browser extension, and command-line tool, allowing users to choose the best method for their needs.
---


Version updated for **https://github.com/Revengesuzuki/rsGuard** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rsguard) to find the latest changes.

## Action Summary

rsGuard is a tool designed to detect and prevent the spread of malicious code disguised as bug fixes in GitHub repositories. It identifies suspicious comments with high points, flags them as either "suspicious" or "malicious," and hides them. rsGuard operates by analyzing fixed rules without relying on AI services, making it efficient and secure for users who maintain or read repositories. The tool is available as a GitHub Action, browser extension, and command-line tool, allowing users to choose the best method for their needs.

## What's Changed

<picture>
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Revengesuzuki/rsguard/v0.2.0/docs/images/banner-light.webp">
  <img src="https://raw.githubusercontent.com/Revengesuzuki/rsguard/v0.2.0/docs/images/banner-dark.webp" width="100%" alt="rsGuard: the reply that fixed it might be malware">
</picture>

### The first public release

Strangers reply to bug reports with a command that "fixed it for me". Run it and you have installed malware. rsGuard finds these replies, hides them and warns everyone else in the thread.

<picture>
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/Revengesuzuki/rsguard/v0.2.0/docs/images/issue-light.webp">
  <img src="https://raw.githubusercontent.com/Revengesuzuki/rsguard/v0.2.0/docs/images/issue-dark.webp" width="100%" alt="A fake fix in an issue, with the rsGuard warning above its command">
</picture>

### Three ways to use it

| | What it does | Start here |
|---|---|---|
| 🛡️ **GitHub Action** | Hides malicious comments, labels the thread and posts a warning | [Set it up](https://github.com/Revengesuzuki/rsguard#github-action) |
| 🌐 **Browser extension** | Warns you and blocks copying, in any repository | [Load it](https://github.com/Revengesuzuki/rsguard#browser-extension) |
| ⌨️ **Command line** | Scans recent posts and changes nothing | [Run it](https://github.com/Revengesuzuki/rsguard#command-line) |

### What it catches

- **Fake fixes:** PowerShell, shell and Windows commands that download something and run it, even when the address is cut into pieces
- **Fake downloads:** archives posted with a password, file-sharing links
- **Fake security alerts:** links that give an app access to your GitHub account
- **Traps for AI assistants:** orders in hidden comments and invisible text

38 rules, each with a reason you can read. No AI service, no API key, no dependencies.

### Good to know

> [!NOTE]
> Start in `report` mode, which changes nothing, and switch to `protect` when the reports look right.

This is an early version. Hiding has been tried on live GitHub issue comments; how many real attacks rsGuard catches [has not been measured yet](https://github.com/Revengesuzuki/rsguard/blob/v0.2.0/docs/accuracy.md). Found a mistake? [Tell us](https://github.com/Revengesuzuki/rsguard/blob/v0.2.0/CONTRIBUTING.md), but please never paste a working malicious command.
