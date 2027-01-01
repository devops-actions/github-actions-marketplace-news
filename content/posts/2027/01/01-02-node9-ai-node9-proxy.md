---
title: node9 Agent Security
date: 2027-01-01 02:55:14 +00:00
tags:
  - node9-ai
  - GitHub Actions
draft: false
repo: https://github.com/node9-ai/node9-proxy
marketplace: https://github.com/marketplace/actions/node9-agent-security
version: v2.106.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action node9 Agent Security scans pull requests to ensure AI agents do not pose a security risk by accessing sensitive resources like Slack, GitHub, email, and databases. It helps maintain secure interactions between AI tools and the organization's systems without requiring additional setup or accounts.
---


Version updated for **https://github.com/node9-ai/node9-proxy** to version **v2.106.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/node9-agent-security) to find the latest changes.

## Action Summary

The GitHub Action node9 Agent Security scans pull requests to ensure AI agents do not pose a security risk by accessing sensitive resources like Slack, GitHub, email, and databases. It helps maintain secure interactions between AI tools and the organization's systems without requiring additional setup or accounts.

## What's Changed

## [2.106.1](https://github.com/node9-ai/node9-proxy/compare/v2.106.0...v2.106.1) (2026-12-31)


### Bug Fixes

* **scan-repo:** a push-only follow-up job is out of a fork's reach; npx x@latest is not excused ([56c0e33](https://github.com/node9-ai/node9-proxy/commit/56c0e332a82857cc404b0daba64005e527dcfe3a))
* **scan:** a command an installed package brings is not a missing name; list every wrong name ([0310d9d](https://github.com/node9-ai/node9-proxy/commit/0310d9d3c4f9dae005d48ef2bd09f0458ed1a823))
* **scan:** read who writes the text, what runs an agent, and which action release is pinned ([701f13e](https://github.com/node9-ai/node9-proxy/commit/701f13e1d6c0820cfdb0b8a8a6a09e572385d114))

