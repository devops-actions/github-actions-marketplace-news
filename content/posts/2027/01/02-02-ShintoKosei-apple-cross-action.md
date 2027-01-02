---
title: "Apple Cross-Compile & DMG/IPA Packager (Linux)"
date: 2027-01-02 02:22:35 +00:00
tags:
  - "ShintoKosei"
  - GitHub Actions
draft: false
repo: "https://github.com/ShintoKosei/apple-cross-action"
marketplace: "https://github.com/marketplace/actions/apple-cross-compile-dmg-ipa-packager-linux"
version: "v3.0.1"
dependentsNumber: "3"
actionType: "Node"
nodeVersion: "24"
actionSummary: "The `apple-cross-action` GitHub Action automates the process of building, signing, and packaging applications across multiple platforms including Linux, Windows, Android Termux, HarmonyOS 7, iPhone/iPad 'a-Shell', and native macOS runners. It supports a wide range of programming languages and frameworks, including mainstream ecosystems like Java, Python, Rust, Swift, and more. The action uses the `apple-cross-core` Rust library to compile and package applications for macOS, iOS, watchOS, tvOS, and visionOS targets directly from Linux hosts. The action handles zero-lld linking and packaging into installable formats like `.dmg`, `.ipa`, and `.pkg`."
---


Version updated for **https://github.com/ShintoKosei/apple-cross-action** to version **v3.0.1**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/apple-cross-compile-dmg-ipa-packager-linux) to find the latest changes.

## Action Summary

The `apple-cross-action` GitHub Action automates the process of building, signing, and packaging applications across multiple platforms including Linux, Windows, Android Termux, HarmonyOS 7, iPhone/iPad 'a-Shell', and native macOS runners. It supports a wide range of programming languages and frameworks, including mainstream ecosystems like Java, Python, Rust, Swift, and more. The action uses the `apple-cross-core` Rust library to compile and package applications for macOS, iOS, watchOS, tvOS, and visionOS targets directly from Linux hosts. The action handles zero-lld linking and packaging into installable formats like `.dmg`, `.ipa`, and `.pkg`.

## What's Changed

### English

Resolves [Issue #3](https://github.com/ShintoKosei/apple-cross-action/issues/3) for cross-compiling `vcpkg` packages (`arm64-osx`, `x64-osx`, `arm64-ios`, and custom Apple triplets) across Linux, Windows, Android Termux, and HarmonyOS 7 hosts, unifies `v3.0.1` (`@v3`) documentation and collapsible mainstream/extended language tables, and enforces bilingual (`### English` + `### 简体中文`) release-note validation in CI and `release.yml`.

#### Added & Fixed
- **`vcpkg` Apple Mach-O Post-Build Tool Aliases (`src/export_env.py`, `src/host_adapter.py`, `src/xcodebuild_shim.py`, `src/brew_deps.py`)**: Stages bare `install_name_tool` (`-> llvm-install-name-tool` / `llvm-objcopy` multicall) and `otool` (`-> llvm-otool` / `llvm-objdump` multicall, alongside unversioned `llvm-otool` and Windows `lipo.exe` with NTFS `ReparsePoint == 0`) directly into `bin_dir` (`GITHUB_PATH`) on non-macOS hosts, supporting `vcpkg` `postbuildlint` and `@rpath` fixups (`otool -l`/`-L` + `install_name_tool -id`/`-change`/`-add_rpath`) without shadowing GNU `ar`/`strip`/`ranlib`/`nm` during host-triplet builds or `/usr/bin/otool` on `macos-14`/`15`.
- **Unified `--print-prog-name=otool` / `nm` & Headless HarmonyOS Vulkan Guard (`src/export_env.py`, `src/host_adapter.py`, `crates/apple-cross-core/subcrates/core-sdk/src/driver.rs`, `subcrates/core-macho/src/gpu_runtime.rs`)**: Extends Clang wrapper and pure-Rust `driver` `--print-prog-name` lookup tables with `otool -> llvm-otool` and `nm -> llvm-nm`, and skips Vulkan initialization inside headless HarmonyOS containers lacking `render_service` / `samgr` IPC sockets.
- **Documentation Version Alignment & Bilingual Release Gate (`README.md`, `README.zh-CN.md`, `CHANGELOG.md`, `docs/*.md`, `.github/workflows/release.yml`, `crates/apple-cross-core/src/release_gate.rs`)**: Aligns all 16 Action references and manuals to `v3.0.1` (`@v3`), separates the 14 mainstream languages/frameworks from the collapsible 16-language/`Wasm2C` extended matrix, ensures blank lines after `</details>` blocks, archives the OnePlus 15 (`SM8850`) + RTX 4090 benchmark ledger, and enforces bilingual `### English` + `### 简体中文` `CHANGELOG.md` sections before publishing GitHub Releases.
- **macOS Python 3.10+ Runtime Discovery & 5-Platform CI Matrix Hardening (`dist/runner.mjs`, `.github/workflows/rust-core.yml`, `.github/workflows/release.yml`)**: Prefers `Python >= 3.10` across Homebrew (`/opt/homebrew/bin/python3`, `/usr/local/bin/python3`) and `PATH` before Apple Xcode `/usr/bin/python3` (3.9) on `macos-15`, adds `windows-11-arm` and `macos-15` to `Rust Core` CI, and sets `fail-fast: false` across release matrices.

### 简体中文

解决 [Issue #3](https://github.com/ShintoKosei/apple-cross-action/issues/3) 中在 Linux、Windows、Android Termux 与 HarmonyOS 7 宿主交叉构建 `vcpkg` 包（`arm64-osx`、`x64-osx`、`arm64-ios` 等 Apple triplet）缺少裸名 Mach-O 工具的问题，统一全仓 `v3.0.1`（`@v3`）文档版本号与主流/扩展语言折叠矩阵，并在 CI 与 `release.yml` 中增加中英双语（`### English` + `### 简体中文`）发行说明校验。

#### 新增与修复
- **`vcpkg` Apple Mach-O 构建后置工具别名（`src/export_env.py`、`src/host_adapter.py`、`src/xcodebuild_shim.py`、`src/brew_deps.py`）**：在非原生 macOS 宿主向 `bin_dir`（`GITHUB_PATH`）注入 `install_name_tool` 与 `otool`（含无版本号 `llvm-otool` 与 Windows `lipo.exe`，支持 `llvm-objcopy` / `llvm-objdump` `argv[0]` 多合一回退；POSIX 采用软链，Windows NTFS 采用 `shutil.copy2` 保持 `ReparsePoint == 0`），支持 `vcpkg` 构建后置 `@rpath` 检查与改写，且不覆盖宿主 GNU `ar`/`strip`/`ranlib`/`nm` 或原生 macOS `/usr/bin/otool`。
- **补齐 `--print-prog-name=otool` / `nm` 映射与无头 HarmonyOS Vulkan 保护（`src/export_env.py`、`src/host_adapter.py`、`crates/apple-cross-core/subcrates/core-sdk/src/driver.rs`、`subcrates/core-macho/src/gpu_runtime.rs`）**：在 Shell 包装器、Windows 驱动与纯 Rust 多合一 `driver` 中补齐 `otool -> llvm-otool` 与 `nm -> llvm-nm` 查询支持，并在缺少 `render_service` / `samgr` IPC 套接字的 HarmonyOS 无头容器中自动跳过 Vulkan 初始化。
- **全仓文档版本对齐与双语发版校验（`README.md`、`README.zh-CN.md`、`CHANGELOG.md`、`docs/*.md`、`.github/workflows/release.yml`、`crates/apple-cross-core/src/release_gate.rs`）**：统一 16 个 Action 示例与参考手册至 `v3.0.1`（`@v3`，保留 `@v2`/`@v1` 兼容说明），首屏直出 14 类主流语言与跨端框架并将 16 门扩展语言与 `Wasm2C` 收纳至折叠面板，补齐 `</details>` 后空行，归档一加 15（`SM8850`）与 RTX 4090 实测数据，并强制要求 GitHub Release 发行说明具备完整中英双语章节。
- **macOS Python 3.10+ 自动选型与 5 平台 CI 矩阵加固（`dist/runner.mjs`、`.github/workflows/rust-core.yml`、`.github/workflows/release.yml`）**：在 `darwin` 宿主优先探测 Homebrew（`/opt/homebrew/bin/python3`、`/usr/local/bin/python3`）及 `PATH` 中 `Python >= 3.10` 解释器，避免误用 Xcode 自带 Python 3.9 引发 `write_text(..., newline="\n")` 异常；在 `Rust Core` 矩阵补齐 `windows-11-arm` 与 `macos-15`，并在发布矩阵全面开启 `fail-fast: false`。

