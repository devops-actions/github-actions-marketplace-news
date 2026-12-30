---
title: agentsync-guard Rule Sync & Privacy Audit
date: 2026-12-30 10:58:24 +00:00
tags:
  - 486subaru486desu
  - GitHub Actions
draft: false
repo: https://github.com/486subaru486desu/agentsync-guard
marketplace: https://github.com/marketplace/actions/agentsync-guard-rule-sync-privacy-audit
version: v0.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `agentsync-guard` automates AI coding assistant rules sync across multiple tools while ensuring privacy and security, including API keys and sensitive local paths. It provides features like `init`, `sync`, `status`, `audit`, `clean-plan`, `hook`, `mcp-audit`, `doctor`, and a web dashboard for managing configurations and rule files across various AI coding assistants.
---


Version updated for **https://github.com/486subaru486desu/agentsync-guard** to version **v0.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agentsync-guard-rule-sync-privacy-audit) to find the latest changes.

## Action Summary

`agentsync-guard` automates AI coding assistant rules sync across multiple tools while ensuring privacy and security, including API keys and sensitive local paths. It provides features like `init`, `sync`, `status`, `audit`, `clean-plan`, `hook`, `mcp-audit`, `doctor`, and a web dashboard for managing configurations and rule files across various AI coding assistants.

## What's Changed

# Local web dashboard and safer rule sync

Edit shared Markdown, select the assistants to update and review each file before confirming. The dashboard runs on your computer, bundles its own assets and supports English and Simplified Chinese. No Node.js installation is needed.

![The AgentSync Guard rule workspace](https://raw.githubusercontent.com/486subaru486desu/agentsync-guard/v0.8.0/assets/dashboard.png)

## Try it

With Python 3.10+ and uv, install the release wheel and run the disposable demo.

```bash
uv tool install https://github.com/486subaru486desu/agentsync-guard/releases/download/v0.8.0/agentsync_guard-0.8.0-py3-none-any.whl
agentsync-guard --version
agentsync-guard web --demo
```

Run `agentsync-guard web` in an initialized project. Keep the local launch link private. Press Ctrl+C in the terminal to stop the server.

## What's new

- **Web dashboard** — Preview edits, save only the shared source or sync selected tools. Inspect privacy findings in the browser. Conflicts and stale previews stop writes.
- **Sync controls** — `sync --abort-on-conflict` and `watch --abort-on-conflict` skip the selected batch if a file conflicts. Files are still replaced individually.
- **Safer pulls** — `pull` now protects divergent shared rules, includes, conditional blocks and target-specific sections. Review with `--dry-run` before replacing a source.
- **Automation** — `status --json` reports drift without rule bodies. The default audit and watcher follow nested includes. Sync checks proposed output before displaying diffs or writing.

## 中文说明

新增中英文 Web 工作台，支持编辑公共规则、勾选同步目标、逐文件预览差异和查看隐私风险。上面的命令会启动临时演示，退出服务后自动清理。已有项目请在项目目录运行 `agentsync-guard web`，新项目先运行 `agentsync-guard init`。

命令行新增整批冲突保护和 JSON 状态报告。反向同步遇到公共源文件已变更或模块化规则时会提示冲突，建议先用 `pull codex --dry-run` 查看差异。

[English guide](https://github.com/486subaru486desu/agentsync-guard/blob/v0.8.0/README.md) · [中文使用说明](https://github.com/486subaru486desu/agentsync-guard/blob/v0.8.0/README.zh-CN.md) · [Full changelog](https://github.com/486subaru486desu/agentsync-guard/compare/v0.7.1...v0.8.0)

