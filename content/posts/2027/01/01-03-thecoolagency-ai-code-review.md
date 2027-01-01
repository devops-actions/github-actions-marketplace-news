---
title: TCA Patchwatch
date: 2027-01-01 03:02:21 +00:00
tags:
  - thecoolagency
  - GitHub Actions
draft: false
repo: https://github.com/thecoolagency/ai-code-review
marketplace: https://github.com/marketplace/actions/tca-patchwatch
version: v0.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action, Patchwatch, automates the process of reviewing pull requests using an OpenAI-compatible API. It fetches code changes from pull requests, sends them to the configured API for review comments, and posts these comments inline on each pull request. The action can be installed through a GitHub App or via an Actions secret for personal use. Users can set parameters such as maximum patch size, paths to ignore, and more in their configuration settings. The bot re-reviews changed files after `git push` updates the pull requests.
---


Version updated for **https://github.com/thecoolagency/ai-code-review** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/tca-patchwatch) to find the latest changes.

## Action Summary

This GitHub Action, Patchwatch, automates the process of reviewing pull requests using an OpenAI-compatible API. It fetches code changes from pull requests, sends them to the configured API for review comments, and posts these comments inline on each pull request. The action can be installed through a GitHub App or via an Actions secret for personal use. Users can set parameters such as maximum patch size, paths to ignore, and more in their configuration settings. The bot re-reviews changed files after `git push` updates the pull requests.

## What's Changed

First release of Patchwatch.

When a pull request is opened or updated, Patchwatch fetches the diff of each
changed file, asks an OpenAI-compatible API for a short review, and posts the
response as an inline comment on the line it concerns.

## Usage

```yaml
jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
    steps:
      - uses: thecoolagency/ai-code-review@ac29f3f89af20ae36a13dec3c1ea2c75c0890b78
        env:
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
          OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}
