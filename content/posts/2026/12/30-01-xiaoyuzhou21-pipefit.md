---
title: pipefit — is your CLI agent-friendly?
date: 2026-12-30 01:05:21 +00:00
tags:
  - xiaoyuzhou21
  - GitHub Actions
draft: false
repo: https://github.com/xiaoyuzhou21/pipefit
marketplace: https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly
version: v0.2.51
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  Pipefit is a CI checker for Claude Code and Codex skills, designed to lint SKILL.md files before they can trigger a build in CI. It helps catch common issues such as missing or misconfigured frontmatter, incorrect trigger descriptions, and dangerous instructions that could potentially poison the supply chain. Pipefit provides stable diagnostic codes and ensures skills are deterministic by hash. The tool is suitable for maintaining a secure and reliable skill repository.
---


Version updated for **https://github.com/xiaoyuzhou21/pipefit** to version **v0.2.51**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly) to find the latest changes.

## Action Summary

**Summary:**
Pipefit is a CI checker for Claude Code and Codex skills, designed to lint SKILL.md files before they can trigger a build in CI. It helps catch common issues such as missing or misconfigured frontmatter, incorrect trigger descriptions, and dangerous instructions that could potentially poison the supply chain. Pipefit provides stable diagnostic codes and ensures skills are deterministic by hash. The tool is suitable for maintaining a secure and reliable skill repository.

## What's Changed

## pipefit v0.2.51 — 本版具体变化见下

### 这版改了什么


### Fixed / 修复

- Host-exec evidence no longer double-counts one call: Codex
  `item.started` + `item.completed` under the same item id and
  repeated Claude `tool_use` blocks under the same id now count
  once in `tool_calls`. A call the host refused
  (`permission_denials` in Claude's result event) never ran, so
  it no longer claims a skill trigger or counts as a tool call.
  How to use: nothing changes in invocation; records from
  `--host-exec` are simply accurate where they were inflated.
- `--host-exec` preflight: a case whose `expect_skill` is not
  in the set under test (usually a typo) is now a usage error
  (exit 2, bilingual) before any host runs, instead of burning
  model quota on a case that could never pass and recording a
  misleading never-trigger. 宿主回归证据去重、被拒调用不算触发；
  `expect_skill` 不在被测集合时跑宿主前退出 2，不烧额度。
### 怎么用

```bash
pipefit skill audit ./my-skill        # 装之前查投毒/换芯，有问题退出码非 0
pipefit skill validate ./my-skill     # 静态体检 SKILL.md
pipefit init --mode sim               # 在技能仓库一键生成 CI 接入
```

### 下载哪个

| 你是 | 下这个 |
|---|---|
| macOS（Apple 芯片） | `pipefit_0.2.51_aarch64.dmg`，未签名，首次右键→打开 |
| Windows | `pipefit_0.2.51_x64-setup.exe`，未签名，SmartScreen→更多信息→仍要运行 |
| Linux | `pipefit_0.2.51_amd64.deb` 或 `.AppImage` |
| 开发者/CI | `pipefit-v0.2.51-<平台>.tar.gz`（Windows 为 `.zip`），解压放进 PATH |
| 校验 | `SHA256SUMS.txt` 覆盖本页全部文件；`sbom.spdx.json` 为零依赖 CLI 的 SBOM |

装完验一下：`pipefit --version` 应输出 `pipefit 0.2.51`。

---

## pipefit v0.2.51 (English)

Concrete changes are listed above (Chinese first, from CHANGELOG). Quick start: `pipefit skill audit ./my-skill` before installing a skill, `pipefit skill validate ./my-skill` for static checks, `pipefit init --mode sim` for CI onboarding. Download table above; verify with `pipefit --version`.

