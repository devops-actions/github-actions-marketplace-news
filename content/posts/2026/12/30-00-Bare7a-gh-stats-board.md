---
title: gh-stats-board
date: 2026-12-30 00:01:06 +00:00
tags:
  - Bare7a
  - GitHub Actions
draft: false
repo: https://github.com/Bare7a/gh-stats-board
marketplace: https://github.com/marketplace/actions/gh-stats-board
version: v1.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates the creation of a customizable contribution board for users' GitHub profiles. It generates boards based on user settings and updates them daily, providing a clear overview of contributions, metrics, and programming languages in one place. The action is designed to be self-contained and runs in a user's repository without requiring any external servers or tracking.
---


Version updated for **https://github.com/Bare7a/gh-stats-board** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/gh-stats-board) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of a customizable contribution board for users' GitHub profiles. It generates boards based on user settings and updates them daily, providing a clear overview of contributions, metrics, and programming languages in one place. The action is designed to be self-contained and runs in a user's repository without requiring any external servers or tracking.

## What's Changed

The first version. Design a board with your GitHub stats in the [editor](https://gh-stats-board.bare7a.eu/), put two files in your profile repo, and a GitHub Action keeps it up to date, dark and light.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Bare7a/gh-stats-board/v1.0.0/docs/images/preset-developer-dark.svg">
  <img alt="A board with sample data" src="https://raw.githubusercontent.com/Bare7a/gh-stats-board/v1.0.0/docs/images/preset-developer-light.svg">
</picture>

## ✨ What's in it

- **Board:** contributions, streaks, 13 metrics and languages in one design, in any order. With four presets, three layouts, three themes, your own colours and a narrow version for phones.
- **Action:** draws the board in your own repo once a day. There's no server in between, and it never shows made-up numbers.
- **Editor:** its preview is the real board, and it never talks to GitHub.
- **Private work:** off by default, counted with a token of your own.
- **Command line:** the same boards with `bunx gh-stats-board`.

## 🚀 How to start

1. Open the [editor](https://gh-stats-board.bare7a.eu/), design your board and fill in your username.
2. Put the config and the workflow it gives you in your profile repo.
3. Paste the snippet into that repo's README.

The workflow uses the Action like this:

```yaml
- uses: Bare7a/gh-stats-board@v1
```

Everything else is in the [guides](https://github.com/Bare7a/gh-stats-board/tree/v1.0.0/docs).

## What's Changed
* feat(GSB-1): Adds the board, the Action, the CLI and the editor by @Bare7a in https://github.com/Bare7a/gh-stats-board/pull/1
* feat(GSB-2): Removes the frame around the board, with a setting to bring it back by @Bare7a in https://github.com/Bare7a/gh-stats-board/pull/2

**Full Changelog**: https://github.com/Bare7a/gh-stats-board/commits/v1.0.0
