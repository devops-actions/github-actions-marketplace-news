---
title: Go - Test Suites
date: 2026-12-31 10:22:52 +00:00
tags:
  - mvrahden
  - GitHub Actions
draft: false
repo: https://github.com/mvrahden/go-test
marketplace: https://github.com/marketplace/actions/go-test-suites
version: v1.45.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the execution of Go test suites, providing detailed reports on passed and failed tests. It allows developers to write tests as regular Go code in structs, making them easy to read and maintain. The action supports running suites separately from regular tests and provides audit features to detect significant changes in behavior.
---


Version updated for **https://github.com/mvrahden/go-test** to version **v1.45.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/go-test-suites) to find the latest changes.

## Action Summary

This GitHub Action automates the execution of Go test suites, providing detailed reports on passed and failed tests. It allows developers to write tests as regular Go code in structs, making them easy to read and maintain. The action supports running suites separately from regular tests and provides audit features to detect significant changes in behavior.

## What's Changed

**Upgrading to v1.45.0**  
The VS Code extension requires gotest CLI v1.45.0 or newer. The CLI requires the gotest runtime at v1.45.0 or newer. To upgrade both in your Go module, run `go get -tool github.com/mvrahden/go-test/cmd/gotest@v1.45.0`.
## What's Changed
* Require compatible runner identities for runtime review by @mvrahden in https://github.com/mvrahden/go-test/pull/359
* Keep bounded review baselines from streamed runs by @mvrahden in https://github.com/mvrahden/go-test/pull/360
* Discover matching local baselines for advisory suite review by @mvrahden in https://github.com/mvrahden/go-test/pull/361
* Pair pull requests with trusted default branch review baselines by @mvrahden in https://github.com/mvrahden/go-test/pull/362
* Show automatic baselines and allow per-folder overrides in VS Code by @mvrahden in https://github.com/mvrahden/go-test/pull/363
* Harden review history and verify automatic helper comparisons end to end by @mvrahden in https://github.com/mvrahden/go-test/pull/364
* Make automatic review work with plain test runs and clarify missing baselines by @mvrahden in https://github.com/mvrahden/go-test/pull/365
* Show a runnable suite and a missing case in the gotest and VS Code READMEs by @mvrahden in https://github.com/mvrahden/go-test/pull/366
* Lead with a runnable Go suite and keep the website in sync with releases by @mvrahden in https://github.com/mvrahden/go-test/pull/367
* Stabilize fixture timing in tests and prepare gotest v1.45.0 by @mvrahden in https://github.com/mvrahden/go-test/pull/368


**Full Changelog**: https://github.com/mvrahden/go-test/compare/v1.44.0...v1.45.0
