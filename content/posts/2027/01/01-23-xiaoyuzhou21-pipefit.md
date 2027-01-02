---
title: "pipefit — is your CLI agent-friendly?"
date: 2027-01-01 23:45:25 +00:00
tags:
  - "xiaoyuzhou21"
  - GitHub Actions
draft: false
repo: "https://github.com/xiaoyuzhou21/pipefit"
marketplace: "https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly"
version: "v0.2.72"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The pipefit GitHub Action checks Claude Code and Codex skills for linting before they trigger CI pipelines, ensuring better visibility of potential issues in the SKILL.md file. It supports both inline annotations and SARIF format reports, providing a robust tool for maintaining high-quality coding standards."
---


Version updated for **https://github.com/xiaoyuzhou21/pipefit** to version **v0.2.72**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly) to find the latest changes.

## Action Summary

The pipefit GitHub Action checks Claude Code and Codex skills for linting before they trigger CI pipelines, ensuring better visibility of potential issues in the SKILL.md file. It supports both inline annotations and SARIF format reports, providing a robust tool for maintaining high-quality coding standards.

## What's Changed

## pipefit v0.2.72 — 本版具体变化见下

### 这版改了什么


### Fixed / 修复

- A YAML boolean or number in `allowed-tools` is no longer
  recorded as a granted tool. The hosts expect a string or
  a list of strings, but `allowed-tools: true` pinned
  `true` in `skill.lock`, `- 42` pinned `42`, and
  `[1.5, Read]` pinned `1.5` next to `Read` — a permission
  surface the skill never declared, with no warning. An
  unquoted boolean/number entry now records nothing, and
  `skill validate` warns that it is not a tool name
  (PF-SKILL-W029), telling the author to write tool names
  as strings. Legitimate spellings are untouched: a
  quoted `"true"`/`"42"` item or an explicit `!!str` tag
  is a string and stays, and so do `yes`/`no` (strings
  under YAML 1.2) and a version-like `1.2.3`. How to use:
  nothing changes in invocation; if your skill writes a
  boolean or number in `allowed-tools`, replace it with
  the tool name you meant (or quote it) and re-run
  `pipefit skill lock` once.
  `allowed-tools` 里的 YAML 布尔或数字不再被记成授予的
  工具。宿主期望的是字符串或字符串列表，但
  `allowed-tools: true` 此前把 `true` 记进 skill.lock，
  `- 42` 记成 `42`，`[1.5, Read]` 把 `1.5` 和 `Read`
  一起记下——一份 skill 从未声明的权限面，还没有任何
  警告。现在未加引号的布尔/数字条目什么都不记，
  `skill validate` 会警告它不是工具名
  （PF-SKILL-W029），并提示工具名写成字符串。合法写法
  不受影响：带引号的 `"true"`/`"42"` 条目或显式
  `!!str` 标签是字符串、原样保留，`yes`/`no`（YAML 1.2
  里是字符串）和版本样的 `1.2.3` 也一样。怎么用：调用
  方式不变；如果你的 skill 在 `allowed-tools` 里写了
  布尔或数字，换成你真正想写的工具名（或加引号）后
  重新跑一次 `pipefit skill lock`。
### 怎么用

```bash
pipefit skill audit ./my-skill        # 装之前查投毒/换芯，有问题退出码非 0
pipefit skill validate ./my-skill     # 静态体检 SKILL.md
pipefit init --mode sim               # 在技能仓库一键生成 CI 接入
```

### 下载哪个

| 你是 | 下这个 |
|---|---|
| macOS（Apple 芯片） | `pipefit_0.2.72_aarch64.dmg`，未签名，首次右键→打开 |
| Windows | `pipefit_0.2.72_x64-setup.exe`，未签名，SmartScreen→更多信息→仍要运行 |
| Linux | `pipefit_0.2.72_amd64.deb` 或 `.AppImage` |
| 开发者/CI | `pipefit-v0.2.72-<平台>.tar.gz`（Windows 为 `.zip`），解压放进 PATH |
| 校验 | `SHA256SUMS.txt` 覆盖本页全部文件；`sbom.spdx.json` 为零依赖 CLI 的 SBOM |

装完验一下：`pipefit --version` 应输出 `pipefit 0.2.72`。

---

## pipefit v0.2.72 (English)

Concrete changes are listed above (Chinese first, from CHANGELOG). Quick start: `pipefit skill audit ./my-skill` before installing a skill, `pipefit skill validate ./my-skill` for static checks, `pipefit init --mode sim` for CI onboarding. Download table above; verify with `pipefit --version`.

