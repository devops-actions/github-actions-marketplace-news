---
title: Xcode Headless iOS Builder on ARM64 Linux (iDroid)
date: 2026-12-30 00:03:24 +00:00
tags:
  - ShintoKosei
  - GitHub Actions
draft: false
repo: https://github.com/ShintoKosei/xcode-linux-arm-action
marketplace: https://github.com/marketplace/actions/xcode-headless-ios-builder-on-arm64-linux-idroid
version: v1.4.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  The xcode-linux-arm-action is a GitHub Action that automates iOS, iPadOS, watchOS, tvOS, macOS, and ARM64 Linux E2E testing using the Open-Source Apple Toolchain Alternative. It leverages `iDroid` and `rcodesign` to run headless `xcodebuild`, execute real Apple OS unit/UI/audio tests across multiple platforms, audit builds, symbolicate them, sign and package `.ipa`, `.tipa`, or Rootless `.deb` bundles directly on GitHub-hosted Ubuntu-24.04-arm runners. This action eliminates the need for macOS runners and avoids redistributing Apple binaries, ensuring a zero-Xcode macOS cross-compilation experience across multiple platforms and languages powered by `apple-cross-core`.
---


Version updated for **https://github.com/ShintoKosei/xcode-linux-arm-action** to version **v1.4.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/xcode-headless-ios-builder-on-arm64-linux-idroid) to find the latest changes.

## Action Summary

The xcode-linux-arm-action is a GitHub Action that automates iOS, iPadOS, watchOS, tvOS, macOS, and ARM64 Linux E2E testing using the Open-Source Apple Toolchain Alternative. It leverages `iDroid` and `rcodesign` to run headless `xcodebuild`, execute real Apple OS unit/UI/audio tests across multiple platforms, audit builds, symbolicate them, sign and package `.ipa`, `.tipa`, or Rootless `.deb` bundles directly on GitHub-hosted Ubuntu-24.04-arm runners. This action eliminates the need for macOS runners and avoids redistributing Apple binaries, ensuring a zero-Xcode macOS cross-compilation experience across multiple platforms and languages powered by `apple-cross-core`.

## What's Changed

### English

Syncs `xcode-linux-arm-action` with companion **`ShintoKosei/apple-cross-action@v2`** (`v2.0.0`, 5 non-Mac host platforms, 14 languages, pure-Rust/WASI `apple-cross-core`), adds local CLI `--no-inject-ui-probe` parity, upgrades all relay examples to `@v2` (including `<1s` `skip-sdk` fast-path signing for Flutter macOS Desktop), and closes documentation, Issue Template, and `SECURITY.md` errata.

#### Added & Changed
- **Local CLI `boot-and-test --no-inject-ui-probe` Parity (`src/local_cli.py`, `tests/test_v130_uitree_probe_ipa.py`)**: Exposed `--no-inject-ui-probe` on `boot-and-test` (`inject_ui_probe=not args.no_inject_ui_probe`) with unit tests covering both default `True` and opt-out `False`.
- **Cross-Repo Relay Examples Upgraded to `apple-cross-action@v2` (`examples/*.yml`)**: Upgraded all `ShintoKosei/apple-cross-action/...` workflow references from `@v1` to `@v2`, added explicit `ipa-out: dist-ios/MyApp-arm64.ipa` alignment in `examples/zero-secret-fullstack-swiftui-e2e.yml`, enabled `skip-sdk: "true"` (`<1s` pure-Rust fast path) in `examples/flutter-macos-desktop.yml`, and marked `APPLE_SDK_ARCHIVE_URL`/`SHA256` as optional on `examples/nsh-ios-relay.yml` & `examples/tauri-v2-ios-relay.yml`.
- **Issue Templates, `SECURITY.md` & Reference Documentation Overhaul (`.github/ISSUE_TEMPLATE/*.yml`, `SECURITY.md`, `README.md`, `README.zh-CN.md`, `CHANGELOG.md`)**:
  - Updated Issue Templates & `SECURITY.md` for `apple-cross-action`, `Rooted Android 16 Termux`, `cache` / zero-Xcode (`test-binary` & `boot-and-test`) modes, and ephemeral `.p8` key teardown scrubbing.
  - Completed bilingual `README.md` & `README.zh-CN.md` reference tables (`stage-ios-sdk` `dyld-cache-path`/`frameworks`, `test-binary` `free-disk-space`/`nano-rootfs`, `boot-and-test` `free-disk-space`/`inject-ui-probe`/`verify-non-blank-screen`/`blank-screen-max-dominant`/`visual-checks-json`, and `actions/cleanup-hook@v1`), fixed `ipados` default model (`iPad14,1`), listed all 16 declarative `ui-script` DSL commands, documented all 8 local CLI subcommands (`bin/xcode-linux-arm` & `bin/xcode-arm.ps1` + Rooted Android 16 Termux), and corrected `v1.2.0` visual-regression & `ui-script` DSL terminology.

### 简体中文

同步对接姊妹仓 **`ShintoKosei/apple-cross-action@v2`**（`v2.0.0`、5 大非 Mac 宿主平台、14 门语言与纯 Rust/WASI `apple-cross-core`），补齐本地 CLI `--no-inject-ui-probe` 参数、将全部接力示例升级至 `@v2`（含 Flutter macOS 桌面端 `<1s` `skip-sdk` 纯 Rust 快路径），并清零文档、Issue 模板与 `SECURITY.md` 勘误。

#### 新增与变更
- **本地 CLI `boot-and-test --no-inject-ui-probe` 对齐（`src/local_cli.py`、`tests/test_v130_uitree_probe_ipa.py`）**：为 `boot-and-test` 补接 `--no-inject-ui-probe` 参数（`inject_ui_probe=not args.no_inject_ui_probe`）并补齐默认 `True` 与禁用 `False` 单测覆盖。
- **跨仓接力示例全面升级至 `apple-cross-action@v2`（`examples/*.yml`）**：将全部 `ShintoKosei/apple-cross-action/...` 引用升为 `@v2`；在 `examples/zero-secret-fullstack-swiftui-e2e.yml` 补齐 `ipa-out: dist-ios/MyApp-arm64.ipa` 与 Job 2 对齐；在 `examples/flutter-macos-desktop.yml` 启用 `skip-sdk: "true"` 纯 Rust `<1s` 快路径；在 `examples/nsh-ios-relay.yml` 与 `examples/tauri-v2-ios-relay.yml` 将 `APPLE_SDK_ARCHIVE_URL`/`SHA256` 降标为可选。
- **Issue 模板、`SECURITY.md` 与双语文档全面勘误（`.github/ISSUE_TEMPLATE/*.yml`、`SECURITY.md`、`README.md`、`README.zh-CN.md`、`CHANGELOG.md`）**：
  - 同步 Issue 模板与 `SECURITY.md` 至 `apple-cross-action`，补入 `Rooted Android 16 Termux`、`cache` / 免 Xcode（`test-binary` 与 `boot-and-test`）模式及 `.p8` 临时私钥擦除说明。
  - 补全双语 `README.md` 与 `README.zh-CN.md` 参数速查表（`stage-ios-sdk`、`test-binary`、`boot-and-test` 全量新增输入输出及 `actions/cleanup-hook@v1`）、修正 `ipados` 默认机型为 `iPad14,1`、补齐 16 条声明式 `ui-script` DSL 指令、重写 8 子命令本地 CLI（`bin/xcode-linux-arm` 与 `bin/xcode-arm.ps1` + Rooted Android 16 Termux 用法），并修正 `v1.2.0` 视觉比对与 `ui-script` DSL 表述。

