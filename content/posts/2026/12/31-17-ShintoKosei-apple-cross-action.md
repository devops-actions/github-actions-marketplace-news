---
title: Apple Cross-Compile & DMG/IPA Packager (Linux)
date: 2026-12-31 17:33:19 +00:00
tags:
  - ShintoKosei
  - GitHub Actions
draft: false
repo: https://github.com/ShintoKosei/apple-cross-action
marketplace: https://github.com/marketplace/actions/apple-cross-compile-dmg-ipa-packager-linux
version: v2.1.0
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  The apple-cross-action is a GitHub Action that automates the cross-compilation, signing, and packaging of applications for macOS, iOS, watchOS, tvOS, and visionOS across Linux, Windows, Android, HarmonyOS, and iPhone/iPad systems. It supports building 14 languages and features GPU acceleration with CUDA and Vulkan support, as well as optional formal signing, notarization, and TestFlight release processes. The action is designed to work out of the box without requiring an Apple account or certificates, making it suitable for developers who want to build for multiple Apple platforms directly from their Linux, Windows, or Android environments.
---


Version updated for **https://github.com/ShintoKosei/apple-cross-action** to version **v2.1.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/apple-cross-compile-dmg-ipa-packager-linux) to find the latest changes.

## Action Summary

The apple-cross-action is a GitHub Action that automates the cross-compilation, signing, and packaging of applications for macOS, iOS, watchOS, tvOS, and visionOS across Linux, Windows, Android, HarmonyOS, and iPhone/iPad systems. It supports building 14 languages and features GPU acceleration with CUDA and Vulkan support, as well as optional formal signing, notarization, and TestFlight release processes. The action is designed to work out of the box without requiring an Apple account or certificates, making it suitable for developers who want to build for multiple Apple platforms directly from their Linux, Windows, or Android environments.

## What's Changed

### English

Delivers the **`v2.1.0` GPU Mega-Batch Compiler, GPU Parallel Mach-O `ld -r` Prelinker, Resident Warm-VRAM Daemon & Zero-Fork Bundle Pipeline** release across the unified 5-member pure-Rust + WASI core engine (`crates/apple-cross-core` `2.1.0`, `schema_version=40`, **`29` subcommands**, zero C dependencies). Verified on dual-host Windows Native MSVC & WSL2 Ubuntu with physical **NVIDIA GeForce RTX 4090** (`win-cuda`, `wsl2-cuda`, `vulkan`, and `cpu-simd`), achieving **`5.98x` whole-project `.c -> .dmg` speedup** (`560.95 ms -> 93.87 ms`, **`10.16x` compile**) on 100% pure-GPU `google/gumbo-parser`, **`2.25 ms` single-file incremental recompile** (`70.75x` `Makefile` serial speedup) via `gpu-daemon`, **4-way byte-identical Mach-O `ld -r` prelinking**, **`2.21x`–`2.45x` faster** iOS `bundle-pipeline` (`71.1 MB` `BevyMobile` & `45.35 MB` `Unity6000`), and **`3.19x` faster** zero-`.iso` streaming `UDZO .dmg` packing.

#### Added & Optimized
- **Whole-Project 2-Dispatch `Mega-Batch` GPU Compiler & Full Darwin `arm64` Function-Pointer Algebra (`crates/apple-cross-core/subcrates/core-sdk/src/gpu_cc.rs`, `subcrates/core-macho/src/gpu_runtime.rs`, `subcrates/core-macho/src/gpu_kernels.rs`)**: Adds `gpu-mega-compile` (`19,569.2 TUs/s` in `6.54 ms` on RTX 4090 `win-cuda` across 128 TUs in 2 GPU dispatches) with persistent pinned host memory (`cuMemHostAlloc`) + 16 MiB VRAM slab + `VkArena`, 68 Apple Silicon `arm64` opcodes, IEEE-754 `float`/`double`/`CGFloat`, `CType::FnPtr` vtables/arrays/indirect `BLR` + stack-spill `BLR X16`, external GOT function/global address-taking, `>16B` `X8` `sret`, Darwin variadic stack ABI + `<stdarg.h>`, C99 compound literals, and non-fragile ObjC classes (`12/12` `100%` pure-GPU pass on `google/gumbo-parser`), with lossless per-TU Fail-Open fallback (`allow_partial=True`, `APPLE_CROSS_GPU_CC=1`).
- **4-Way Byte-Identical GPU Parallel Mach-O `ld -r` Prelinker (`crates/apple-cross-core/subcrates/core-macho/src/gpu_linker.rs`, `gpu-prelink`)**: Embeds 5th zero-`nvcc` hardware compute kernel (`gpu_macho_reloc_remap` in `PTX64 sm_75` + `SPIR-V 1.0`) with dedicated async DMA pinned offset isolation, merging hundreds of `.o`/`.a` inputs into 1 relocatable `MH_OBJECT`, deduplicating `__cstring` tail substrings, coalescing C++20 `N_WEAK_DEF` weak templates, preserving `MH_SUBSECTIONS_VIA_SYMBOLS` `-dead_strip` boundaries, and achieving exact 4-way byte parity (`cpu-simd == cuda == vulkan == cuda --daemon`) on Windows & WSL2.
- **Whole-Project A/B Builder & Cross-Platform Resident Warm-VRAM Daemon (`crates/apple-cross-core/src/gpu_daemon.rs`, `gpu-build-project`, `gpu-daemon`)**: `gpu-build-project --ab-compare` benchmarks `Mega-Batch + Auto-Multi-PCH -> gpu-prelink -> ld64.lld -> codesign -> dmg-pack` end-to-end; `gpu-daemon` provides zero-crate authenticated `127.0.0.1` loopback IPC (`0o600` token state file, detached Win32 handle-clean background spawn, `900s` idle reaper), persistent pre-warmed VRAM Arena, and a `256 MiB` header-mtime-aware content-addressed RAM `.o` cache (`--daemon` / `APPLE_CROSS_GPU_DAEMON=1`).
- **6-Chain All-Platform Shader/CUDA Matrix & Anti-Stub Metallib Guard (`crates/apple-cross-core/subcrates/core-sdk/src/shader_pipeline.rs`, `src/apple_asset_compilers.py`)**: Adds `shader-compile` and `shader-matrix --run-self-test` (`glsl-to-spirv`, `hlsl-to-spirv`, `spirv-to-msl`, `msl-to-air`, `air-to-metallib`, `cuda-to-ptx`) across all 6 host environments including WASI (`1.99 ms`), enforcing `is_authentic_air` so non-Apple toolchains never emit stub `default.metallib` files shadowing on-device `default.metal.src` JIT.
- **Wave-0 `Auto-Multi-PCH`, Zero-`.iso` Streaming `dmg-pack`, Single-Process `bundle-pipeline` & `.sdk-shared-pool/` CAS (`auto_pch.rs`, `dmg_pack.rs`, `bundle_pipeline.rs`, `synth_sdks.rs`)**: Multi-line `/* ... */` license comment guard scanning (`258/262` = `98.5%` PCH hit on `SDL3 01-snake`, `1.46x` whole-project speedup), lock-free Windows `OnceLock<File>` + `seek_read` (`read_exact_at` on Unix) in `IsoSectorSource`, deduplicated `-fmodules` `-idirafter` across all 5 driver wrappers, isolated `.appex` deep signing, and `10.26s` 8-SDK CAS synthesis (`-75%` disk).

### 简体中文

正式发布 **`v2.1.0` GPU `Mega-Batch` 整项目批编译器、GPU 并行 Mach-O `ld -r` 预链接器、常驻热显存守护进程与零 `fork` 出包管线版**，统一驱动零 C 依赖的 5 成员纯 Rust + WASI 核心底座（`crates/apple-cross-core` `2.1.0`，`schema_version=40`，共 **`29` 项子命令**）。经 Windows 原生 MSVC 与 WSL2 Ubuntu 双端及物理 **NVIDIA GeForce RTX 4090** 全门禁实测：`google/gumbo-parser` 100% 纯 GPU 整项目 `.c -> .dmg` 提速 **`5.98x`**（`560.95 ms -> 93.87 ms`，编译提速 **`10.16x`**），`gpu-daemon` 单文件增量重编仅 **`2.25 ms`**（`Makefile` 逐文件串行提速 **`70.75x`**），`gpu-prelink` 双端 **4 路逐字节一致**，71.1 MB `BevyMobile` 与 45.35 MB `Unity6000` `bundle-pipeline` 提速 **`2.21x`–`2.45x`**，零 `.iso` 流式 `UDZO .dmg` 提速 **`3.19x`**。

#### 新增与优化
- **Whole-Project 2-Dispatch `Mega-Batch` GPU 编译器与全模式 Darwin `arm64` 函数指针代数（`gpu_cc.rs`、`gpu_runtime.rs`、`gpu_kernels.rs`）**：新增 `gpu-mega-compile`（RTX 4090 `win-cuda` 128-TU 仅 `6.54 ms` / `19,569.2 TUs/s`），支持 68 条 Apple Silicon `arm64` 指令、`float`/`double`/`CGFloat`、`CType::FnPtr` 结构体虚表/函数指针数组/栈溢出 `BLR X16`、外部符号 GOT 取址、`>16B` `X8` `sret`、Darwin 变参栈传递 + `<stdarg.h>`、复合字面量与非脆弱 ObjC 类（`google/gumbo-parser` `12/12` `100%` 纯 GPU 通过），并支持按 TU 无损 Fail-Open 回退（`allow_partial=True`，`APPLE_CROSS_GPU_CC=1`）。
- **双端 4 路逐字节一致的 GPU 并行 Mach-O `ld -r` 预链接器（`crates/apple-cross-core/subcrates/core-macho/src/gpu_linker.rs`、`gpu-prelink`）**：内嵌第 5 颗免 `nvcc` 硬件计算核函数 `gpu_macho_reloc_remap`（`PTX64 sm_75` + `SPIR-V 1.0`，独立异步 DMA 偏移防竞态），单次派发合并数百个 `.o`/`.a`、折叠 `__cstring` 尾部子串与 C++20 `N_WEAK_DEF` 弱符号、保留 `MH_SUBSECTIONS_VIA_SYMBOLS` 死代码裁剪边界，在 Windows 与 WSL2 均达成 `cpu-simd == cuda == vulkan == cuda --daemon` 逐字节一致。
- **整项目开/关 GPU 对照构建器与跨平台常驻热显存守护进程（`crates/apple-cross-core/src/gpu_daemon.rs`、`gpu-build-project`、`gpu-daemon`）**：`gpu-build-project --ab-compare` 单进程串联完整构建出包对比；`gpu-daemon` 采用零外部依赖 `127.0.0.1` 128-bit 会话令牌认证 IPC（Unix `0o600` 权限、Windows `HANDLE_FLAG_INHERIT` 清理无挂死分离启动、`900s` 空闲自毁）、常驻预热 VRAM Arena 与 `256 MiB` 头文件 `mtime` 感知的内存 `.o` 缓存（`--daemon` / `APPLE_CROSS_GPU_DAEMON=1`）。
- **6 链路全平台着色器/CUDA 矩阵与真伪 Metallib 守卫（`shader_pipeline.rs`、`src/apple_asset_compilers.py`）**：新增 `shader-compile` 与 `shader-matrix --run-self-test`（覆盖全部 6 种运行环境，WASI `1.99 ms` 全通），引入 `is_authentic_air` 严禁非官方工具链生成空壳 `default.metallib` 遮蔽真机 `default.metal.src` 运行时 JIT。
- **Wave-0 `Auto-Multi-PCH`、零 `.iso` `dmg-pack`、单进程 `bundle-pipeline` 与 `.sdk-shared-pool/` CAS（`auto_pch.rs`、`dmg_pack.rs`、`bundle_pipeline.rs`、`synth_sdks.rs`）**：支持跨行 `/* ... */` 许可证块注释扫描（`SDL3 01-snake` `258/262` = `98.5%` 命中 PCH，整包提速 `1.46x`）、Windows `OnceLock<File>` + `seek_read` 无锁并发读、5 处 `-fmodules` `-idirafter` 去重、嵌套 `.appex` 权限隔离深签与 `10.26s` 8-SDK 硬链接池冷合成（省 `75%` 磁盘）。

