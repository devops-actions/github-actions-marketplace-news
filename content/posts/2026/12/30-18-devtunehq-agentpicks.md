---
title: Agent Picks
date: 2026-12-30 18:32:08 +00:00
tags:
  - devtunehq
  - GitHub Actions
draft: false
repo: https://github.com/devtunehq/agentpicks
marketplace: https://github.com/marketplace/actions/agent-picks
version: v0.25.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The action runs Agent Picks jobs on your machine or in CI using the coding agents you already have. It automates error tracking, database selection, and provides a transcript of each run's actions, code changes, and API calls. Key capabilities include local and remote runs, error tracking, success checks, and upload to DevTune for analytics.
---


Version updated for **https://github.com/devtunehq/agentpicks** to version **v0.25.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-picks) to find the latest changes.

## Action Summary

The action runs Agent Picks jobs on your machine or in CI using the coding agents you already have. It automates error tracking, database selection, and provides a transcript of each run's actions, code changes, and API calls. Key capabilities include local and remote runs, error tracking, success checks, and upload to DevTune for analytics.

## What's Changed

- Docker images and containers you make from an Agent Picks image now stay. An upgrade and `cleanup` deleted any image you saved with `docker commit` or built on one, because Docker copies our label to it. `cleanup` also deleted containers you started from our images, and any run could delete a container started from a saved run. They now remove only what `agentpicks` made ([clean up](https://docs.devtune.ai/agent-picks/cli-runs#clean-up)).
- An upgrade and `cleanup` now keep an Agent Picks image while a container uses it. `cleanup` lists the images it kept: remove their containers and run it again to delete them.
- On Docker 29, an upgrade and `cleanup` now also remove Agent Picks builds that lost their tag. Docker 29 leaves untagged images out of its list, so they stayed on disk. Without Docker's `buildx`, a failed agent install can leave an untagged image that `cleanup` no longer removes. `docker image prune` does.
- `requests.jsonl` and `requests-started.jsonl` no longer keep the query of any web address, where an app can send a key or token. A short hash of it is kept as `query`. A part of a path that looks like a key or token reads `[redacted-1a2b3c4d]`, where the ending is a short hash of that part. Bundles made by earlier versions still hold whole addresses, so check them before you share them ([what a bundle holds](https://docs.devtune.ai/agent-picks/cli-results#the-bundle)).
- `compare-sdk` now refuses a candidate whose `os`, `cpu`, `libc` or `directories.bin` differs from the baseline's. Such a candidate could read as passed even when npm refuses to install it. Keep these as published and pack again ([what to keep unchanged](https://docs.devtune.ai/agent-picks/compare-sdk#test-an-unpublished-change)).


