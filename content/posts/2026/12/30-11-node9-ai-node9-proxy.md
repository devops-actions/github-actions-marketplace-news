---
title: node9 Agent Security
date: 2026-12-30 11:29:34 +00:00
tags:
  - node9-ai
  - GitHub Actions
draft: false
repo: https://github.com/node9-ai/node9-proxy
marketplace: https://github.com/marketplace/actions/node9-agent-security
version: v2.104.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action "node9 Agent Security" scans every pull request to ensure AI agents have access only to the resources they need. It helps prevent malicious actions by checking and monitoring agent configurations. This ensures secure communication between AI agents, repositories, and other services.
---


Version updated for **https://github.com/node9-ai/node9-proxy** to version **v2.104.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/node9-agent-security) to find the latest changes.

## Action Summary

The GitHub Action "node9 Agent Security" scans every pull request to ensure AI agents have access only to the resources they need. It helps prevent malicious actions by checking and monitoring agent configurations. This ensures secure communication between AI agents, repositories, and other services.

## What's Changed

## [2.104.1](https://github.com/node9-ai/node9-proxy/compare/v2.104.0...v2.104.1) (2026-12-30)


### Bug Fixes

* **policy:** the sudo review reads what runs, not text a command carries ([e1aa841](https://github.com/node9-ai/node9-proxy/commit/e1aa8412916f3fca0e5c4c2f7943078eac0077f2)), closes [node9Firewall#536](https://github.com/node9Firewall/issues/536)
* **scan-repo:** a hook that only looks like it downloads code is listed, not counted ([78bc92a](https://github.com/node9-ai/node9-proxy/commit/78bc92a842e402d0e1084e8f42bedf80391381db))
* **scan-repo:** review questions for grants and guarded hooks; tighter guard reading ([2a430d8](https://github.com/node9-ai/node9-proxy/commit/2a430d8ea9ca944e4b64dd713fa269e43bd6352d))

