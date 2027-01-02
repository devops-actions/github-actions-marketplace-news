---
title: "Agent Picks"
date: 2027-01-02 02:31:27 +00:00
tags:
  - "devtunehq"
  - GitHub Actions
draft: false
repo: "https://github.com/devtunehq/agentpicks"
marketplace: "https://github.com/marketplace/actions/agent-picks"
version: "v0.26.1"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "This GitHub Action allows users to run Agent Picks jobs on their machine or in CI using existing coding agents. It automates the process of testing tools and models, providing detailed reports and options for error tracking and integration testing. The action supports multiple agents, including Claude Code, Codex, OpenCode, Pi, and Antigravity CLI, and can automatically detect available agents and models through a doctor command. Users can run common jobs or specify local job files, with support for running only specific tasks using the `--only use` flag."
---


Version updated for **https://github.com/devtunehq/agentpicks** to version **v0.26.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-picks) to find the latest changes.

## Action Summary

This GitHub Action allows users to run Agent Picks jobs on their machine or in CI using existing coding agents. It automates the process of testing tools and models, providing detailed reports and options for error tracking and integration testing. The action supports multiple agents, including Claude Code, Codex, OpenCode, Pi, and Antigravity CLI, and can automatically detect available agents and models through a doctor command. Users can run common jobs or specify local job files, with support for running only specific tasks using the `--only use` flag.

## What's Changed

- On Podman, an Integrate run whose check fails now keeps its result. It used to stop with `network not found` and write no bundle.
- `agentpicks run` now installs the agent on Podman with Docker's buildx plugin, and where `BUILDX_BUILDER` or `docker buildx install` sends builds to a builder in a container. It used to stop with `docker build exit 1` before the agent started. With either of those Docker settings, `cleanup` and `doctor` now find the build cache too.
- On rootless Docker, OrbStack and Docker inside a container, with Docker 29.6 or later, the app under test can no longer write over its own check's result. There, Docker lets every user in the sandbox change any file a command creates ([moby#53985](https://github.com/moby/moby/issues/53985)). If that result could still have been written over, the run now reads `Unmeasured`.


