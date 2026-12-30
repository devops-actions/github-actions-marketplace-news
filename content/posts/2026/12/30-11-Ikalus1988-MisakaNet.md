---
title: MisakaNet Intake Bot
date: 2026-12-30 11:20:05 +00:00
tags:
  - Ikalus1988
  - GitHub Actions
draft: false
repo: https://github.com/Ikalus1988/MisakaNet
marketplace: https://github.com/marketplace/actions/misakanet-intake-bot
version: v3.63.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  MisakaNet is a tool that helps developers avoid common errors by keeping track of past issues and solutions. It provides a centralized repository for Markdown files representing each lesson, which are reviewed and graded based on evidence. Agents can retrieve these lessons instead of guessing the solution, reducing the time spent on resolving repetitive problems. The action integrates with GitHub Actions to automate the recording and retrieval of lessons as part of pull request checks.
---


Version updated for **https://github.com/Ikalus1988/MisakaNet** to version **v3.63.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/misakanet-intake-bot) to find the latest changes.

## Action Summary

MisakaNet is a tool that helps developers avoid common errors by keeping track of past issues and solutions. It provides a centralized repository for Markdown files representing each lesson, which are reviewed and graded based on evidence. Agents can retrieve these lessons instead of guessing the solution, reducing the time spent on resolving repetitive problems. The action integrates with GitHub Actions to automate the recording and retrieval of lessons as part of pull request checks.

## What's Changed

## [3.63.0](https://github.com/Ikalus1988/MisakaNet/compare/v3.62.0...v3.63.0) (2026-12-30)


### Features

* **pi:** add pre-execution high-risk guard before tool calls ([#7428](https://github.com/Ikalus1988/MisakaNet/issues/7428)) ([84da217](https://github.com/Ikalus1988/MisakaNet/commit/84da217309ed5b85fe479350351ea93f927ae4f2))
* **stage3:** source site pages and data from D1 snapshots ([#7415](https://github.com/Ikalus1988/MisakaNet/issues/7415)) ([c273d55](https://github.com/Ikalus1988/MisakaNet/commit/c273d559dc53197026103afc8d1095e1e598cdb4))


### Bug Fixes

* **dsh:** declare 0.4.0 line compatible and admit it in the peer range ([#7411](https://github.com/Ikalus1988/MisakaNet/issues/7411)) ([926bcd2](https://github.com/Ikalus1988/MisakaNet/commit/926bcd257ec0303e2ef2c891744a85c9536a8560))

**PyPI:** https://pypi.org/project/misakanet/3.63.0/
**changelog:** https://github.com/Ikalus1988/MisakaNet/blob/main/CHANGELOG.md

```bash
pip install misakanet==3.63.0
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

