---
title: pipefit — is your CLI agent-friendly?
date: 2026-12-30 18:29:41 +00:00
tags:
  - xiaoyuzhou21
  - GitHub Actions
draft: false
repo: https://github.com/xiaoyuzhou21/pipefit
marketplace: https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly
version: v0.2.56
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:** pipefit is an automated CI checker for Claude Code and Codex skills. It ensures SKILL.md files are linted before triggering, providing detailed diagnostic codes for issues such as frontmatter errors, trigger descriptions lacking phrases like "trigger", missing referenced files, or excessive content length that could consume context budget. The action supports both inline annotations in PRs and SARIF 2.1.0 reports for integration with Code Scanning, with options to customize its output format.
---


Version updated for **https://github.com/xiaoyuzhou21/pipefit** to version **v0.2.56**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly) to find the latest changes.

## Action Summary

**Summary:** pipefit is an automated CI checker for Claude Code and Codex skills. It ensures SKILL.md files are linted before triggering, providing detailed diagnostic codes for issues such as frontmatter errors, trigger descriptions lacking phrases like "trigger", missing referenced files, or excessive content length that could consume context budget. The action supports both inline annotations in PRs and SARIF 2.1.0 reports for integration with Code Scanning, with options to customize its output format.

## What's Changed

## pipefit v0.2.56 — 本版具体变化见下

### 这版改了什么


### Fixed / 修复

- `--host-cmd` templates no longer eat Windows path separators
  (issue #14): a backslash escaped whatever followed it, so
  `C:\Users\me\claude.cmd` collapsed to `C:Usersmeclaude.cmd`
  (same inside double quotes) and the host was never found. A
  backslash now escapes only whitespace, a quote, or another
  backslash; before any other character it stays literal, so
  quoted and unquoted Windows paths survive intact while
  `my\ host` and `\"` keep working. How to use: write the path
  as-is, e.g. `--host-cmd 'C:\Users\me\claude.cmd run {prompt}'`
  or double-quote it when it contains spaces.
  `--host-cmd` 模板不再吃掉 Windows 路径分隔符：以前反斜杠
  转义其后任意字符，`C:\Users\me\claude.cmd` 会塌成
  `C:Usersmeclaude.cmd`（双引号内同样），宿主根本找不到。
  现在反斜杠只转义空白、引号与反斜杠本身，其余情况原样
  保留，带引号或不带引号的 Windows 路径都完整保留，
  `my\ host`、`\"` 等真转义照旧可用。用法：路径照写即可，
  如 `--host-cmd 'C:\Users\me\claude.cmd run {prompt}'`，
  路径含空格时用双引号包住。
### 怎么用

```bash
pipefit skill audit ./my-skill        # 装之前查投毒/换芯，有问题退出码非 0
pipefit skill validate ./my-skill     # 静态体检 SKILL.md
pipefit init --mode sim               # 在技能仓库一键生成 CI 接入
```

### 下载哪个

| 你是 | 下这个 |
|---|---|
| macOS（Apple 芯片） | `pipefit_0.2.56_aarch64.dmg`，未签名，首次右键→打开 |
| Windows | `pipefit_0.2.56_x64-setup.exe`，未签名，SmartScreen→更多信息→仍要运行 |
| Linux | `pipefit_0.2.56_amd64.deb` 或 `.AppImage` |
| 开发者/CI | `pipefit-v0.2.56-<平台>.tar.gz`（Windows 为 `.zip`），解压放进 PATH |
| 校验 | `SHA256SUMS.txt` 覆盖本页全部文件；`sbom.spdx.json` 为零依赖 CLI 的 SBOM |

装完验一下：`pipefit --version` 应输出 `pipefit 0.2.56`。

---

## pipefit v0.2.56 (English)

Concrete changes are listed above (Chinese first, from CHANGELOG). Quick start: `pipefit skill audit ./my-skill` before installing a skill, `pipefit skill validate ./my-skill` for static checks, `pipefit init --mode sim` for CI onboarding. Download table above; verify with `pipefit --version`.

