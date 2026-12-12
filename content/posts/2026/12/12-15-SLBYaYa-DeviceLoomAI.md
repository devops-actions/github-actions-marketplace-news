---
title: DeviceLoomAI mobile tests
date: 2026-12-12 15:02:40 +00:00
tags:
  - SLBYaYa
  - GitHub Actions
draft: false
repo: https://github.com/SLBYaYa/DeviceLoomAI
marketplace: https://github.com/marketplace/actions/deviceloomai-mobile-tests
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  DeviceLoomAI is a macOS application that allows users to view and control multiple iOS simulators, Android devices, and even real USB iPhones with MCP-compatible AI clients. The main function is to provide a unified workspace for multi-device testing and development on a Mac, enabling simultaneous access and operations across different environments. It supports features like device management, operation automation, and cross-device problem annotation, along with CI/CD workflows and visual regression tests.
---


Version updated for **https://github.com/SLBYaYa/DeviceLoomAI** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deviceloomai-mobile-tests) to find the latest changes.

## Action Summary

DeviceLoomAI is a macOS application that allows users to view and control multiple iOS simulators, Android devices, and even real USB iPhones with MCP-compatible AI clients. The main function is to provide a unified workspace for multi-device testing and development on a Mac, enabling simultaneous access and operations across different environments. It supports features like device management, operation automation, and cross-device problem annotation, along with CI/CD workflows and visual regression tests.

## What's Changed

首个 DeviceLoomAI GitHub Action 版本，可在 CI 中运行移动端 `.mob` 测试。

- 在 macOS runner 上创建临时 iPhone 模拟器，或用 `device` 指定已准备的设备。
- 运行结束上传测试结果和可用的失败证据，可从工作流的 Artifacts 下载。

```yaml
- uses: SLBYaYa/DeviceLoomAI@v0.1.0
  with:
    test-file: tests/smoke.mob
```

[GitHub Actions 接入说明](https://github.com/SLBYaYa/DeviceLoomAI/blob/main/docs/WORKFLOWS.md#github-actions)
