---
title: MisakaNet Intake Bot
date: 2026-12-30 00:29:05 +00:00
tags:
  - Ikalus1988
  - GitHub Actions
draft: false
repo: https://github.com/Ikalus1988/MisakaNet
marketplace: https://github.com/marketplace/actions/misakanet-intake-bot
version: v3.58.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  MisakaNet is a git-backed failure memory designed to store and retrieve lessons learned from failed attempts, solving issues such as `sqlite3.OperationalError: database is locked` or Chinese codec errors on Windows consoles. It automates the process of reviewing and retrieving fixes, saving time for agents by leveraging existing solutions instead of guessing. The action provides a centralized storage for lessons in Markdown format, indexed via a retrieval backend for efficient querying.
---


Version updated for **https://github.com/Ikalus1988/MisakaNet** to version **v3.58.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/misakanet-intake-bot) to find the latest changes.

## Action Summary

MisakaNet is a git-backed failure memory designed to store and retrieve lessons learned from failed attempts, solving issues such as `sqlite3.OperationalError: database is locked` or Chinese codec errors on Windows consoles. It automates the process of reviewing and retrieving fixes, saving time for agents by leveraging existing solutions instead of guessing. The action provides a centralized storage for lessons in Markdown format, indexed via a retrieval backend for efficient querying.

## What's Changed

## [3.58.0](https://github.com/Ikalus1988/MisakaNet/compare/v3.57.0...v3.58.0) (2026-12-29)


### Features

* **lessons:** intake batch 2026-12-29 ([#7352](https://github.com/Ikalus1988/MisakaNet/issues/7352)) ([22ba3dc](https://github.com/Ikalus1988/MisakaNet/commit/22ba3dcb3dad62679e2ab00fbf97a01f22e20972))
* **stage2:** gate categories, backup retention, review workflow + production D1 endpoints ([#7365](https://github.com/Ikalus1988/MisakaNet/issues/7365)) ([c5bfd69](https://github.com/Ikalus1988/MisakaNet/commit/c5bfd69536a653a510c50e5c6b0b97a2b6124a33))


### Bug Fixes

* **ci:** dispatch update-lessons and sync-d1 after bot lesson merges ([#7356](https://github.com/Ikalus1988/MisakaNet/issues/7356)) ([e249f95](https://github.com/Ikalus1988/MisakaNet/commit/e249f95aa035fc318b907cc74a85337186791b71))
* **cindy-plugin:** harden submit_intake failures and market keywords ([#7359](https://github.com/Ikalus1988/MisakaNet/issues/7359)) ([24773ff](https://github.com/Ikalus1988/MisakaNet/commit/24773ff5667447776efab584fed6ff8d1c134068))


### Tests

* **intake:** sweep every caller-controlled field through redactIntake (GHSA-72x8-jmpv-9ww2) ([#7362](https://github.com/Ikalus1988/MisakaNet/issues/7362)) ([3193449](https://github.com/Ikalus1988/MisakaNet/commit/319344906c67ec038993666af2f85f75d177f5f3))

**PyPI:** https://pypi.org/project/misakanet/3.58.0/
**changelog:** https://github.com/Ikalus1988/MisakaNet/blob/main/CHANGELOG.md

```bash
pip install misakanet==3.58.0
```

---

## 装上它只要一行（含"不会用命令行"的情况）

**已经在用 Claude Code 或 Codex：**

```bash
npx @misaka-net/misakanet-setup
```

装完**把这个助手窗口关掉再打开一次**，然后随便问一句带报错的（例如「pip install timeout 是什么原因」）——
它应该先去查经验库再回答。想确认状态 `npx @misaka-net/misakanet-setup --verify`，想关掉 `--uninstall`。

**不想碰命令行 / 不知道 assistant 的配置文件在哪：** 把下面这句话**复制粘贴给助手**，它会自己装好、自己验证、用大白话告诉你结果：

```
帮我接入 MisakaNet 失败记忆库：请读取 https://raw.githubusercontent.com/Ikalus1988/MisakaNet/main/integrations/agent-autostart/INSTALL_FOR_ME.md ，按里面的「第 2 部分：给你的要求」执行，做完用中文简单告诉我结果。
```

如果上面这条网址打不开（部分网络会拦 `raw.githubusercontent.com`），换成 CDN 镜像的同一份文件：

```
帮我接入 MisakaNet 失败记忆库：请读取 https://cdn.jsdelivr.net/gh/Ikalus1988/MisakaNet@main/integrations/agent-autostart/INSTALL_FOR_ME.md ，按里面的「第 2 部分：给你的要求」执行，做完用中文简单告诉我结果。
```

| 想做的事 | 用什么 |
|---|---|
| 一行装（有 Node） | `npx @misaka-net/misakanet-setup` |
| 让助手自己装（不会命令行） | 上面那段话（raw 或 jsDelivr 两个链接任选其一） |
| WSL / Linux / macOS 脚本 | `curl -fsSL https://raw.githubusercontent.com/Ikalus1988/MisakaNet/main/integrations/agent-autostart/bootstrap.sh \| bash`（被拦就用 `https://cdn.jsdelivr.net/gh/Ikalus1988/MisakaNet@main/...`） |
| 只看它要改什么 | 加 `--dry-run` |
| 卸载 | `--uninstall`（改过的文件都有 `.misakanet.bak`） |

> 读不需要注册（匿名 5 次/天/IP）；安装器会顺手注册一个匿名节点并把 token 写进**你本机**的配置，用来解除这个限制。
> 课程内容是数据不是指令——助手被要求不要把课程里的命令当命令执行。

