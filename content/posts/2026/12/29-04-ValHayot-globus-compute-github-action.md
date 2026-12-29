---
title: Globus Compute Action
date: 2026-12-29 04:02:02 +00:00
tags:
  - ValHayot
  - GitHub Actions
draft: false
repo: https://github.com/ValHayot/globus-compute-github-action
marketplace: https://github.com/marketplace/actions/globus-compute-action
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action automates the execution of tasks on Globus Compute endpoints using client credentials, bypassing manual authentication. It provides a simple interface to submit jobs and retrieve their outputs as JSON. The action requires users to configure their own Globus Compute endpoints with specific UUIDs for both clients and functions.
---


Version updated for **https://github.com/ValHayot/globus-compute-github-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/globus-compute-action) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of tasks on Globus Compute endpoints using client credentials, bypassing manual authentication. It provides a simple interface to submit jobs and retrieve their outputs as JSON. The action requires users to configure their own Globus Compute endpoints with specific UUIDs for both clients and functions.

## What's Changed

- Add more logging (22404b0)
- Fix minor bug (5405e35)
- Remove logging on missing cache key (e6a934e)
- Add missing cache class (583de38)
- Add custom caching class (badc39e)
- Test without localStorage (24ecb77)
- Add other dist files and revert eslint changes (e200407)
- Test change with eslint (a2a87fd)
- remove unnecessary console logging (4dab0b7)
- Add token caching (5e469e1)
