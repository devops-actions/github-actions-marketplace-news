---
title: pipefit — is your CLI agent-friendly?
date: 2026-12-30 10:16:44 +00:00
tags:
  - xiaoyuzhou21
  - GitHub Actions
draft: false
repo: https://github.com/xiaoyuzhou21/pipefit
marketplace: https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly
version: v0.2.54
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **pipefit is a CI checker for Claude Code and Codex skills. It lints your SKILL.md to ensure it contains necessary components like a trigger description, referenced files, and avoids dangerous instructions before triggering actions in CI pipelines. This tool helps maintain robust and secure skill definitions by detecting potential issues early on.**
---


Version updated for **https://github.com/xiaoyuzhou21/pipefit** to version **v0.2.54**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly) to find the latest changes.

## Action Summary

**pipefit is a CI checker for Claude Code and Codex skills. It lints your SKILL.md to ensure it contains necessary components like a trigger description, referenced files, and avoids dangerous instructions before triggering actions in CI pipelines. This tool helps maintain robust and secure skill definitions by detecting potential issues early on.**

## What's Changed

## pipefit v0.2.54 — 本版具体变化见下

### 这版改了什么


### Fixed / 修复

- Host-exec evidence no longer claims a trigger when a command
  merely names a skill's path (issue #14): `ls`, `grep`, `echo`,
  `test -f`, or `stat` on `skills/<name>/SKILL.md` used to record
  that skill as `actual_skill` even though the host never loaded
  it, which could turn a never-trigger into a false pass. A
  command now counts only when it actually reads the file
  (`cat`, `head`, `tail`, `sed -n …p`, `Get-Content`, …,
  including inside a `bash -lc '…'` wrapper; `sed -i` edits do
  not count), and when one command reads two skills the first
  one read is claimed, in command order. How to use: nothing
  changes in invocation — records simply stop crediting skills
  the host only looked at. 宿主回归证据不再把「命令里提到
  SKILL.md 路径」当触发：`ls`/`grep`/`echo` 等只是看一眼路径
  不再记为已触发，只有真正读出文件内容（`cat`/`head` 等，
  含 `bash -lc` 包裹）才算；一条命令读两个 skill 时按命令
  顺序记第一个读到的。用法不变。
### 怎么用

```bash
pipefit skill audit ./my-skill        # 装之前查投毒/换芯，有问题退出码非 0
pipefit skill validate ./my-skill     # 静态体检 SKILL.md
pipefit init --mode sim               # 在技能仓库一键生成 CI 接入
```

### 下载哪个

| 你是 | 下这个 |
|---|---|
| macOS（Apple 芯片） | `pipefit_0.2.54_aarch64.dmg`，未签名，首次右键→打开 |
| Windows | `pipefit_0.2.54_x64-setup.exe`，未签名，SmartScreen→更多信息→仍要运行 |
| Linux | `pipefit_0.2.54_amd64.deb` 或 `.AppImage` |
| 开发者/CI | `pipefit-v0.2.54-<平台>.tar.gz`（Windows 为 `.zip`），解压放进 PATH |
| 校验 | `SHA256SUMS.txt` 覆盖本页全部文件；`sbom.spdx.json` 为零依赖 CLI 的 SBOM |

装完验一下：`pipefit --version` 应输出 `pipefit 0.2.54`。

---

## pipefit v0.2.54 (English)

Concrete changes are listed above (Chinese first, from CHANGELOG). Quick start: `pipefit skill audit ./my-skill` before installing a skill, `pipefit skill validate ./my-skill` for static checks, `pipefit init --mode sim` for CI onboarding. Download table above; verify with `pipefit --version`.

