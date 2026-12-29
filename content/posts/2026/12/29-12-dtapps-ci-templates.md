---
title: Fetch CI Template Scripts
date: 2026-12-29 12:08:23 +00:00
tags:
  - dtapps
  - GitHub Actions
draft: false
repo: https://github.com/dtapps/ci-templates
marketplace: https://github.com/marketplace/actions/fetch-ci-template-scripts
version: v1.6.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action ci-templates automates the process of integrating and executing various CI/CD workflows related to code reviews, security scanning, SCA analysis, Code Wiki generation, knowledge base maintenance, release cleanup, and more. It uses tools like cnbcool/code-review, cnbcool/cnb-sechook, and cnbcool/code-security-config to perform AI-driven code review, sensitive information and vulnerability statistics collection, and code safety configuration validation. The action outputs results and sends notifications to multiple IM platforms for CI/CD workflows, enhancing collaboration and visibility in the development process.
---


Version updated for **https://github.com/dtapps/ci-templates** to version **v1.6.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fetch-ci-template-scripts) to find the latest changes.

## Action Summary

The GitHub Action ci-templates automates the process of integrating and executing various CI/CD workflows related to code reviews, security scanning, SCA analysis, Code Wiki generation, knowledge base maintenance, release cleanup, and more. It uses tools like cnbcool/code-review, cnbcool/cnb-sechook, and cnbcool/code-security-config to perform AI-driven code review, sensitive information and vulnerability statistics collection, and code safety configuration validation. The action outputs results and sends notifications to multiple IM platforms for CI/CD workflows, enhancing collaboration and visibility in the development process.

## What's Changed

### chore

- [[`8dce6b3`](https://github.com/dtapps/ci-templates/commit/8dce6b32505b387b3bba6559a5d9ba3ef576d29a)] **- deps:** bump GitHub Actions（非 major） (renovate[bot])


### Continuous Integration

- [[`0e2f47c`](https://github.com/dtapps/ci-templates/commit/0e2f47c80be6997cafdbfd4751f05f7b9dbb0fc9)] **-** 为插件发布工作流添加 docker 运行模式支持 (dtapps)
- [[`ad2606f`](https://github.com/dtapps/ci-templates/commit/ad2606ff4d72d5699929acb9a006f06a831ca445)] **-** 各工作流新增打印工具版本阶段 (dtapps)
- [[`815fae1`](https://github.com/dtapps/ci-templates/commit/815fae13a422b8ba53c70af7023f6a6d04807ee8)] **-** 将各工作流 GO_BUILD_JOBS 提升至 3 (dtapps)
- [[`cf5fbd1`](https://github.com/dtapps/ci-templates/commit/cf5fbd1b6c31bb34def004e17a04302acbafa9b9)] **-** 支持通过环境变量覆盖 GO_TEST_FLAGS 与 NODE_DIR (dtapps)
- [[`8b9fea7`](https://github.com/dtapps/ci-templates/commit/8b9fea7ee5d4a8e61089beb967a1a16831211f58)] **-** 支持通过环境变量覆盖 Taskfile 检查配置 (dtapps)
- [[`8a0de52`](https://github.com/dtapps/ci-templates/commit/8a0de5226fa88374c069f411f20ce82a054d63e9)] **-** 移除插件发布工作流中多余的平台构建项 (dtapps)


### Features

- [[`5fb81d1`](https://github.com/dtapps/ci-templates/commit/5fb81d18150431540676738e7abdea12ebd930b0)] **- ci:** 新增 Taskfile 检查模板并纳入缓存版本隔离 (dtapps)

