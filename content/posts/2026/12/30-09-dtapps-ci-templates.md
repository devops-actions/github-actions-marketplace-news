---
title: Fetch CI Template Scripts
date: 2026-12-30 09:24:29 +00:00
tags:
  - dtapps
  - GitHub Actions
draft: false
repo: https://github.com/dtapps/ci-templates
marketplace: https://github.com/marketplace/actions/fetch-ci-template-scripts
version: v1.6.9
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action provides a collection of CI/CD templates and scripts to automate various tasks in cloud-native applications. It integrates with CNB (Cloud Native Buildpacks) pipelines, offering AI code review, security scanning, Software Bill of Materials (SBOM) generation, and more. Key features include automated notifications for sensitive information and vulnerabilities, the ability to generate Code Wiki and knowledge bases, and regular cleanup of release artifacts.
---


Version updated for **https://github.com/dtapps/ci-templates** to version **v1.6.9**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fetch-ci-template-scripts) to find the latest changes.

## Action Summary

This GitHub Action provides a collection of CI/CD templates and scripts to automate various tasks in cloud-native applications. It integrates with CNB (Cloud Native Buildpacks) pipelines, offering AI code review, security scanning, Software Bill of Materials (SBOM) generation, and more. Key features include automated notifications for sensitive information and vulnerabilities, the ability to generate Code Wiki and knowledge bases, and regular cleanup of release artifacts.

## What's Changed

### Build System

- [[`8c7dcf0`](https://github.com/dtapps/ci-templates/commit/8c7dcf04546e85183b0e4bd09a9cd96cd402125c)] **-** 添加 Node 检查与覆盖率任务，完善 Taskfile 配置及脚本 (dtapps)


### Continuous Integration

- [[`09d8860`](https://github.com/dtapps/ci-templates/commit/09d88605b89b12925ed42eee5aa9ed507b5605eb)] **-** 为所有 CI 覆盖率工作流添加上传 GitHub Code Quality 的支持 (dtapps)
- [[`9d77be3`](https://github.com/dtapps/ci-templates/commit/9d77be34008013e45c03ee840d4a1cb4dc211345)] **-** 在 CI 工作流中替换前端占位脚本为构建步骤 (dtapps)
- [[`e5ff75a`](https://github.com/dtapps/ci-templates/commit/e5ff75a716f03928032d9039fa8280e4eaf128cc)] **-** 在各工作流中统一补充前端构建步骤 (dtapps)

