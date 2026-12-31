---
title: Touchdown ref
date: 2026-12-31 03:11:24 +00:00
tags:
  - deepvariance
  - GitHub Actions
draft: false
repo: https://github.com/deepvariance/touchdown
marketplace: https://github.com/marketplace/actions/touchdown-ref
version: v0.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Touchdown is a coding agent that automates testing and refactoring to help developers improve their code quickly and efficiently. It can be used to run tests, fix failing ones, and integrate with various model providers such as OpenAI and Anthropic.
---


Version updated for **https://github.com/deepvariance/touchdown** to version **v0.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/touchdown-ref) to find the latest changes.

## Action Summary

Touchdown is a coding agent that automates testing and refactoring to help developers improve their code quickly and efficiently. It can be used to run tests, fix failing ones, and integrate with various model providers such as OpenAI and Anthropic.

## What's Changed

- Blender, HyperFrames and video editing are ready to connect. Type `/apps`, or `touchdown apps` in a terminal, choose one, see what it sets up and what it may do, and agree once. It works in the same conversation, and the same place removes it. Touchdown does not install programs: if one is missing, it says which. Blender, its server and HyperFrames are other people's projects, and we are not partners. See [Blender, HyperFrames and video editing](docs/extending.md#blender-hyperframes-and-video-editing)
- Skills in `~/.config/touchdown/skills` can run the programs they bring. The sandbox and the fixed rules refused them, because your keys are in the folder above. The keys stay closed, and so do `.env` files in a skill. This works where there is a sandbox
- A command that was reviewed for another reason, such as files outside the project, now gets the internet that the agent asked for. Before, it ran without and could hang. The review now says that the command uses the internet, and a rule or a yes for the same command without it does not count
- The check is found by itself for Crystal projects (`crystal spec`). Thanks to @sar-kaar

