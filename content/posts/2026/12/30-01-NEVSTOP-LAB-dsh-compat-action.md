---
title: DSH plugin compatibility
date: 2026-12-30 01:25:54 +00:00
tags:
  - NEVSTOP-LAB
  - GitHub Actions
draft: false
repo: https://github.com/NEVSTOP-LAB/dsh-compat-action
marketplace: https://github.com/marketplace/actions/dsh-plugin-compatibility
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the compatibility check for DSH plugins in a repository against specified DeepSeek Harness (DSH) versions. It ensures that plugins can be installed, combined, and loaded on the target DSH version by leveraging the `engines.dsh` configuration and verifies the installation locally before running workflows. The action is designed to work on both GitHub-managed runners and self-hosted Linux runners, with support for Node.js installations through GitHub Actions defaults.
---


Version updated for **https://github.com/NEVSTOP-LAB/dsh-compat-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dsh-plugin-compatibility) to find the latest changes.

## Action Summary

This GitHub Action automates the compatibility check for DSH plugins in a repository against specified DeepSeek Harness (DSH) versions. It ensures that plugins can be installed, combined, and loaded on the target DSH version by leveraging the `engines.dsh` configuration and verifies the installation locally before running workflows. The action is designed to work on both GitHub-managed runners and self-hosted Linux runners, with support for Node.js installations through GitHub Actions defaults.

## What's Changed

## 变更

- 自测反向用例改用 `test/expect-reject` 包装：捕获检查脚本非零退出码并断言具体失败原因，按预期拒绝后步骤以 0 退出，不再在 GitHub Actions Annotations 中显示错误。
- 三个反向用例分别断言 `engines.dsh` 拒绝、入口 import 缺少依赖与不兼容 Node.js 的具体失败原因。

本版本未改变 Action 的输入、输出与运行时检查行为。

## 使用

```yaml
- uses: NEVSTOP-LAB/dsh-compat-action@v1
  with:
    dsh-version: ${{ matrix.dsh }}
```

`v1` 指向最新的 v1.x 版本。

## 文档

- [使用与检查行为](https://github.com/NEVSTOP-LAB/dsh-compat-action/blob/main/docs/usage.md)
- [开发与发布](https://github.com/NEVSTOP-LAB/dsh-compat-action/blob/main/docs/development.md)

