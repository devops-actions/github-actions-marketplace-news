---
title: Fetch CI Template Scripts
date: 2026-12-29 17:05:23 +00:00
tags:
  - dtapps
  - GitHub Actions
draft: false
repo: https://github.com/dtapps/ci-templates
marketplace: https://github.com/marketplace/actions/fetch-ci-template-scripts
version: v1.6.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action automates various tasks related to the CI/CD pipeline, including code review, security scans, and release management. It uses CNB (Cloud Native Buildpacks) templates and scripts to streamline these processes, enhancing collaboration and ensuring code quality and security throughout the development lifecycle.
---


Version updated for **https://github.com/dtapps/ci-templates** to version **v1.6.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fetch-ci-template-scripts) to find the latest changes.

## Action Summary

This GitHub Action automates various tasks related to the CI/CD pipeline, including code review, security scans, and release management. It uses CNB (Cloud Native Buildpacks) templates and scripts to streamline these processes, enhancing collaboration and ensuring code quality and security throughout the development lifecycle.

## What's Changed

### chore

- [[`8dce6b3`](https://github.com/dtapps/ci-templates/commit/8dce6b32505b387b3bba6559a5d9ba3ef576d29a)] **- deps:** bump GitHub Actions（非 major） (renovate[bot])


### Continuous Integration

- [[`0e2f47c`](https://github.com/dtapps/ci-templates/commit/0e2f47c80be6997cafdbfd4751f05f7b9dbb0fc9)] **-** 为插件发布工作流添加 docker 运行模式支持 (dtapps)
- [[`4af6b11`](https://github.com/dtapps/ci-templates/commit/4af6b113c391c3e31437f1de45fa304f999de5d2)] **-** 使用工作流所在仓库的模板脚本替代远端引用 (dtapps)
- [[`76835af`](https://github.com/dtapps/ci-templates/commit/76835af00479950adb82e34c97a4c379bfbcd7fa)] **-** 修正 PNPM_BIN 启动入口的路径解析 (dtapps)
- [[`ad2606f`](https://github.com/dtapps/ci-templates/commit/ad2606ff4d72d5699929acb9a006f06a831ca445)] **-** 各工作流新增打印工具版本阶段 (dtapps)
- [[`815fae1`](https://github.com/dtapps/ci-templates/commit/815fae13a422b8ba53c70af7023f6a6d04807ee8)] **-** 将各工作流 GO_BUILD_JOBS 提升至 3 (dtapps)
- [[`cf5fbd1`](https://github.com/dtapps/ci-templates/commit/cf5fbd1b6c31bb34def004e17a04302acbafa9b9)] **-** 支持通过环境变量覆盖 GO_TEST_FLAGS 与 NODE_DIR (dtapps)
- [[`8b9fea7`](https://github.com/dtapps/ci-templates/commit/8b9fea7ee5d4a8e61089beb967a1a16831211f58)] **-** 支持通过环境变量覆盖 Taskfile 检查配置 (dtapps)
- [[`070db11`](https://github.com/dtapps/ci-templates/commit/070db1119f092c88e7083860784b2f48560218bf)] **-** 移除各工作流的 CI 去重检查任务 (dtapps)
- [[`8a0de52`](https://github.com/dtapps/ci-templates/commit/8a0de5226fa88374c069f411f20ce82a054d63e9)] **-** 移除插件发布工作流中多余的平台构建项 (dtapps)


### Features

- [[`5fb81d1`](https://github.com/dtapps/ci-templates/commit/5fb81d18150431540676738e7abdea12ebd930b0)] **- ci:** 新增 Taskfile 检查模板并纳入缓存版本隔离 (dtapps)

