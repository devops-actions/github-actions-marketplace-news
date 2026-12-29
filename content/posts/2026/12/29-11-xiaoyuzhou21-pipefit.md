---
title: pipefit — is your CLI agent-friendly?
date: 2026-12-29 11:42:00 +00:00
tags:
  - xiaoyuzhou21
  - GitHub Actions
draft: false
repo: https://github.com/xiaoyuzhou21/pipefit
marketplace: https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly
version: v0.2.41
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:** 
  `pipefit` is a CI checker for Claude Code and Codex skills that ensures SKILL.md files are linted before they trigger actions. It provides inline annotations in PRs, supports SARIF format for Code Scanning, and offers stable diagnostic codes for various issues such as missing frontmatter, no trigger phrasing, or context budget exhaustion. The action is available via releases, crates.io, and source code installation, with a focus on security verification through SHA256 sums and build attestation.
---


Version updated for **https://github.com/xiaoyuzhou21/pipefit** to version **v0.2.41**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pipefit-is-your-cli-agent-friendly) to find the latest changes.

## Action Summary

**Summary:** 
`pipefit` is a CI checker for Claude Code and Codex skills that ensures SKILL.md files are linted before they trigger actions. It provides inline annotations in PRs, supports SARIF format for Code Scanning, and offers stable diagnostic codes for various issues such as missing frontmatter, no trigger phrasing, or context budget exhaustion. The action is available via releases, crates.io, and source code installation, with a focus on security verification through SHA256 sums and build attestation.

## What's Changed

## pipefit v0.2.41

Claude Code / Codex Skill 的 CI 检查工具：SKILL.md lint（触发描述/引用/危险指令/上下文预算）+ 确定性打包/验包；次要能力 probe 检查 CLI 自动化就绪度。界面默认跟随语言环境（含 zh 即中文），也可用 --lang zh|en 切换。

### 下载（普通用户下安装包，开发者下命令行包）

| 你是 | 文件 | 说明 |
|---|---|---|
| macOS 用户 | `pipefit_*_aarch64.dmg` | 双击挂载，拖进「应用程序」（未签名，首次右键→打开） |
| Windows 用户 | `pipefit_*_x64-setup.exe` | 双击安装（未签名，SmartScreen→更多信息→仍要运行） |
| Linux 用户 | `pipefit_*_amd64.deb` 或 `.AppImage` | deb 双击/apt 安装；AppImage 免安装 |
| 开发者 | `pipefit-v0.2.41-*.tar.gz` / `.zip` | 命令行版，放进 PATH 用 |
| 所有人 | `SHA256SUMS.txt` / `sbom.spdx.json` | 校验和覆盖本页全部文件；SBOM 为 CLI 范围（零依赖）；资产另有 GitHub 构建证明，验法见 docs/security.md |

下载对应平台的包，校验 SHA256SUMS.txt 后把 pipefit 放进 PATH，运行 pipefit --version 验证，pipefit probe <命令> 开始体检。

---

## pipefit v0.2.41 (English)

CI checker for Claude Code / Codex skills: SKILL.md lint plus deterministic pack/verify; secondary probe checks CLI Agent Automation Readiness. The interface follows your locale by default; --lang zh|en overrides it.

Download the package for your platform, verify it against SHA256SUMS.txt, put pipefit on your PATH, check pipefit --version, then run pipefit probe <command>.

**Full Changelog**: https://github.com/xiaoyuzhou21/pipefit/releases

