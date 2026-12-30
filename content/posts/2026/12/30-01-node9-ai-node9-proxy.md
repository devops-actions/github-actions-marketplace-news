---
title: node9 Agent Security
date: 2026-12-30 01:15:45 +00:00
tags:
  - node9-ai
  - GitHub Actions
draft: false
repo: https://github.com/node9-ai/node9-proxy
marketplace: https://github.com/marketplace/actions/node9-agent-security
version: v2.104.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action node9 Agent Security scans pull requests to ensure AI agents do not pose a security risk to the repository. It checks configuration and prevents unauthorized actions on Slack, GitHub, email, and databases. The action does not require installation or account setup, providing a simple way to maintain agent security in repositories.
---


Version updated for **https://github.com/node9-ai/node9-proxy** to version **v2.104.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/node9-agent-security) to find the latest changes.

## Action Summary

The GitHub Action node9 Agent Security scans pull requests to ensure AI agents do not pose a security risk to the repository. It checks configuration and prevents unauthorized actions on Slack, GitHub, email, and databases. The action does not require installation or account setup, providing a simple way to maintain agent security in repositories.

## What's Changed

# [2.104.0](https://github.com/node9-ai/node9-proxy/compare/v2.103.0...v2.104.0) (2026-12-29)


### Bug Fixes

* **scan-repo:** a failed registry lookup is "not checked", not malicious ([8f2d566](https://github.com/node9-ai/node9-proxy/commit/8f2d566f04d38c0760c942ab50da240875326af6))
* **scan-repo:** no package warning when another source supplies the package ([67d72c6](https://github.com/node9-ai/node9-proxy/commit/67d72c6413e1aafe0eb1082a9defd90971e79282))
* **scan:** stop taking ids for cards, count an approval once, keep real keys apart ([1208cdb](https://github.com/node9-ai/node9-proxy/commit/1208cdbc4d53600f269a7293dd771f776965c27f))


### Features

* **scan:** write the first screen for a person who does not have node9 ([e569aa7](https://github.com/node9-ai/node9-proxy/commit/e569aa732d0247af195f73b6e744984bcee433ab))

