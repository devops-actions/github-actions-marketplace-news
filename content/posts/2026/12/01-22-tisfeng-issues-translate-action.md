---
title: Issues and PRs Translator
date: 2026-12-01 22:39:27 +00:00
tags:
  - tisfeng
  - GitHub Actions
draft: false
repo: https://github.com/tisfeng/issues-translate-action
marketplace: https://github.com/marketplace/actions/issues-and-prs-translator
version: v2.10.1
dependentsNumber: "3"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the translation of issues, pull request comments, and review comments between specified languages using Google Translate. It supports customizing bots with `BOT_GITHUB_TOKEN` or PATs, handles language routing, and translates long text effectively. The action is suitable for managing translations in multiple languages within a repository without manual intervention.
---


Version updated for **https://github.com/tisfeng/issues-translate-action** to version **v2.10.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/issues-and-prs-translator) to find the latest changes.

## Action Summary

This GitHub Action automates the translation of issues, pull request comments, and review comments between specified languages using Google Translate. It supports customizing bots with `BOT_GITHUB_TOKEN` or PATs, handles language routing, and translates long text effectively. The action is suitable for managing translations in multiple languages within a repository without manual intervention.

## What's Changed

修复 Issue 和 PR 长评论在超过 Google 翻译单次 5,000 字符上限时失败的问题。

长文本优先按段落或句子拆分，各段翻译成功后再合并发布。补充了长度边界、Unicode 切分和分段失败时不发布译文的测试。

