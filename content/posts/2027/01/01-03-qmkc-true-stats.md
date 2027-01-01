---
title: True Stats
date: 2027-01-01 03:18:57 +00:00
tags:
  - qmkc
  - GitHub Actions
draft: false
repo: https://github.com/qmkc/true-stats
marketplace: https://github.com/marketplace/actions/true-stats
version: v1.0.0
dependentsNumber: "2"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action true-stats is a TypeScript tool that generates two SVG cards from user data. It counts repositories, excluding generated code and leaves out commits not owned by the user. The action can be integrated into existing workflows to automate GitHub stats updates in a profile repository. It supports various layouts such as normal, donut, and pie charts, and provides an option for a detailed stats card that includes stars, commits, pull requests, issues, contributions, reviews, discussions, and more.
---


Version updated for **https://github.com/qmkc/true-stats** to version **v1.0.0**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/true-stats) to find the latest changes.

## Action Summary

The GitHub Action true-stats is a TypeScript tool that generates two SVG cards from user data. It counts repositories, excluding generated code and leaves out commits not owned by the user. The action can be integrated into existing workflows to automate GitHub stats updates in a profile repository. It supports various layouts such as normal, donut, and pie charts, and provides an option for a detailed stats card that includes stars, commits, pull requests, issues, contributions, reviews, discussions, and more.

## What's Changed

First release.

True Stats is a GitHub Action that draws two SVG cards for your profile README: **top languages** and **GitHub stats**.

## Highlights

- Counts organization repositories and repositories of others that you committed to, not only your own.
- Leaves out generated and vendored code (STM32CubeMX drivers, `node_modules`, build output), with rules you can override. Respects `.gitattributes`.
- Three ways to weigh repositories that are not entirely yours: `share`, `lines` and `full`.
- Stats card with rank, icons and 46 locales. All-time commits include private and organization repositories.
- 75 themes plus `auto`, which follows light and dark mode. Five layouts for the language card.
- Accepts the inputs and options of github-readme-stats-action, so an existing workflow moves over by changing one `uses:` line.
- Results are cached between runs; only repositories with new commits are read again.

## Usage

```yaml
- uses: qmkc/true-stats@v1
  with:
    token: ${{ secrets.STATS_TOKEN }}
    path: profile/top-langs.svg
    options: username=${{ github.repository_owner }}&theme=auto
```

See the [README](https://github.com/qmkc/true-stats#readme) for every option.
