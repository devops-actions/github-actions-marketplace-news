---
title: Setup npm
date: 2026-12-30 10:00:57 +00:00
tags:
  - munierujp
  - GitHub Actions
draft: false
repo: https://github.com/munierujp/setup-npm
marketplace: https://github.com/marketplace/actions/setup-npm
version: v3.1.0
dependentsNumber: "15"
actionType: Node
nodeVersion: 24
actionSummary: |
  **Summary:**
  
  The `setup-npm` GitHub Action uses Corepack to set a specific version of npm and npx for an entire GitHub Actions workflow, ensuring consistent package management across different steps in a job. It helps automate the setup of npm and npx by installing Corepack within the workspace and enabling it for later tasks, ensuring that each step uses the same npm version specified in the root `package.json`. This is particularly useful for maintaining consistency in build environments between development and CI/CD pipelines.
---


Version updated for **https://github.com/munierujp/setup-npm** to version **v3.1.0**.

- This action is used across all versions by **15** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-npm) to find the latest changes.

## Action Summary

**Summary:**

The `setup-npm` GitHub Action uses Corepack to set a specific version of npm and npx for an entire GitHub Actions workflow, ensuring consistent package management across different steps in a job. It helps automate the setup of npm and npx by installing Corepack within the workspace and enabling it for later tasks, ensuring that each step uses the same npm version specified in the root `package.json`. This is particularly useful for maintaining consistency in build environments between development and CI/CD pipelines.

## What's Changed

## Setup npm v3.1.0

Setup npm now runs as a JavaScript action built with TypeScript and the GitHub Actions Toolkit. It no longer requires Bash. [#35](https://github.com/munierujp/setup-npm/pull/35)

**Runner requirement:** Self-hosted runners must support Node.js 24 JavaScript actions. Update your runner before upgrading if needed. The runner supplies the action runtime, so you can keep your project’s Node.js version. Setup still uses Node.js and npm from the job’s PATH to install and run Corepack 0.37.0.

Workflows using `munierujp/setup-npm@v3` on compatible runners need no changes. The root `packageManager` requirement and npm and npx version selection are unchanged.

## 日本語

setup-npm を TypeScript と GitHub Actions Toolkit で実装した JavaScript アクションに移行しました。Bash がない環境でも実行できます。 [#35](https://github.com/munierujp/setup-npm/pull/35)

**ランナーの要件**　セルフホストランナーをお使いの場合は、Node.js 24 の JavaScript アクションに対応していることを確認し、必要に応じてランナーを更新してください。アクション自体はランナー内蔵の Node.js で動作するため、プロジェクトの Node.js のバージョンはそのまま使えます。Corepack 0.37.0 の導入と実行には、引き続きジョブの PATH 上にある Node.js と npm を使用します。

対応済みのランナーで `munierujp/setup-npm@v3` を使っている場合、ワークフローの変更は不要です。ルートの `packageManager` の指定方法と、npm と npx のバージョン選択に変更はありません。

### Pin v3.1.0 / コミット SHA で固定する場合

```yaml
- uses: munierujp/setup-npm@02bfb2c6dae5fe28c3456409bb93bedbfb356f80 # v3.1.0
```

[Full changelog / 変更一覧](https://github.com/munierujp/setup-npm/compare/v3.0.0...v3.1.0)

