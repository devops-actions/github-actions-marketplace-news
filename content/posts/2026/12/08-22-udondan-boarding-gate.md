---
title: Boarding gate
date: 2026-12-08 22:52:27 +00:00
tags:
  - udondan
  - GitHub Actions
draft: false
repo: https://github.com/udondan/boarding-gate
marketplace: https://github.com/marketplace/actions/boarding-gate
version: v1.16.2
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  This GitHub Action queues workflow runs to ensure only one run uses shared resources at a time, such as test stacks or environments. It prioritizes pull requests based on labels and handles outdated branches by releasing the turn when newer commits are pushed. The action ensures runs wait until their pull request is ready for testing without cancelling pending runs, providing flexibility in managing workflow concurrency.
---


Version updated for **https://github.com/udondan/boarding-gate** to version **v1.16.2**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/boarding-gate) to find the latest changes.

## Action Summary

This GitHub Action queues workflow runs to ensure only one run uses shared resources at a time, such as test stacks or environments. It prioritizes pull requests based on labels and handles outdated branches by releasing the turn when newer commits are pushed. The action ensures runs wait until their pull request is ready for testing without cancelling pending runs, providing flexibility in managing workflow concurrency.

## What's Changed

## [1.16.2](https://github.com/udondan/boarding-gate/compare/v1.16.1...v1.16.2) (2026-12-08)


### Bug Fixes

* cancel the run of a closed pull request and retry failed lock refs ([#125](https://github.com/udondan/boarding-gate/issues/125)) ([1bd1ae2](https://github.com/udondan/boarding-gate/commit/1bd1ae2f99fb5c40536a26de730a1470018ab568))
