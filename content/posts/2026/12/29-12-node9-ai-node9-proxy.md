---
title: node9 Agent Security
date: 2026-12-29 12:18:58 +00:00
tags:
  - node9-ai
  - GitHub Actions
draft: false
repo: https://github.com/node9-ai/node9-proxy
marketplace: https://github.com/marketplace/actions/node9-agent-security
version: v2.103.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:** The GitHub Action node9 Agent Security scans every pull request to prevent AI agents from accessing unauthorized repositories or tools. It helps maintain security and ensures that agents are only allowed to access trusted resources, reducing the risk of data breaches or misuse.
---


Version updated for **https://github.com/node9-ai/node9-proxy** to version **v2.103.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/node9-agent-security) to find the latest changes.

## Action Summary

**Summary:** The GitHub Action node9 Agent Security scans every pull request to prevent AI agents from accessing unauthorized repositories or tools. It helps maintain security and ensures that agents are only allowed to access trusted resources, reducing the risk of data breaches or misuse.

## What's Changed

# [2.103.0](https://github.com/node9-ai/node9-proxy/compare/v2.102.0...v2.103.0) (2026-12-29)


### Bug Fixes

* **ci-check:** a branch name looked up in this repository is not fork code ([6db09c9](https://github.com/node9-ai/node9-proxy/commit/6db09c92cd8b4cfa9725cd6686709e9c4d873634))
* **ci-check:** a host that only ends like cursor.com is not Cursor ([21acef0](https://github.com/node9-ai/node9-proxy/commit/21acef06db1e3c40300f003987efaeedafb87276))
* **ci-check:** offer the comment filter only where it works ([efcdfb6](https://github.com/node9-ai/node9-proxy/commit/efcdfb6ea1a4569139455d66c7d26ddaa119a366))
* **posture:** open a possible SSH key once and judge that handle ([e4fe6a9](https://github.com/node9-ai/node9-proxy/commit/e4fe6a93451800d578ed1dfb0d738aba60e432ce))
* **scan-repo:** a quarantined PyPI name is taken; read install commands in comments ([d0f83ab](https://github.com/node9-ai/node9-proxy/commit/d0f83ab7ad46d3b55d950fcd0de30cf485f517f3))
* **scan-repo:** a skipped symlink outside the agent folders is a note ([af561b9](https://github.com/node9-ai/node9-proxy/commit/af561b906d596e02ec3ac8c69ed8d334bc8ffa27))
* **scan-repo:** an incomplete scan names its real cause ([d23f919](https://github.com/node9-ai/node9-proxy/commit/d23f919ffa293c904aebd91b030d58c0d74af1d1))
* **scan-repo:** ask every package name, and say only what a 404 proves ([4fbab3f](https://github.com/node9-ai/node9-proxy/commit/4fbab3f57425c267a285eb3301af0c0af58425c0))
* **scan-repo:** do not call a workflow safe because its agent is gated ([f173b6a](https://github.com/node9-ai/node9-proxy/commit/f173b6a0b5eb9e50ffb90e96d4e2a0f819080433))
* **scan, posture, gate:** first-run reports say what happened ([c351052](https://github.com/node9-ai/node9-proxy/commit/c3510529cc0e395edec3be8fde75d72019ee12db))
* **scan:** input-only prompt is tag mode; run logs reach the agent ([5fb8e57](https://github.com/node9-ai/node9-proxy/commit/5fb8e57a5784b2236a95856aa41c87462f59aa2c))
* **scan:** leave the decoys node9 planted out of the exposed credentials ([4f3236a](https://github.com/node9-ai/node9-proxy/commit/4f3236aded0a2c341b13e04e0066edf50622a0b1))


### Features

* **ci-check:** see the Cursor CLI in a run step as an agent ([6b398e0](https://github.com/node9-ai/node9-proxy/commit/6b398e0b08dfa6bedf5eb334c28cf6145294ce35))
* **engine:** ask before an agent writes a git hook file ([20efaa6](https://github.com/node9-ai/node9-proxy/commit/20efaa6979846e8e9c7ec1f7a35c21a509b1cc67))
* **scan-repo:** alert when an outsider's comment on a team pull request reaches a shell agent ([40c1a10](https://github.com/node9-ai/node9-proxy/commit/40c1a10484dc14a985efd3dd7b65a396f7492fb3))
* **scan-repo:** show the wrong package names a pull request adds ([ef75767](https://github.com/node9-ai/node9-proxy/commit/ef757678fb0a4b7aabe6940ad024ecaccf411a56)), closes [node9Firewall#481](https://github.com/node9Firewall/issues/481)

