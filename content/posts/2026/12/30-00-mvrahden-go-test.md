---
title: Go - Test Suites
date: 2026-12-30 00:54:06 +00:00
tags:
  - mvrahden
  - GitHub Actions
draft: false
repo: https://github.com/mvrahden/go-test
marketplace: https://github.com/marketplace/actions/go-test-suites
version: v1.44.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  gotest is an extension to Go's testing framework that converts Go structs into test suites, allowing for easier review and maintenance of tests. It runs each suite in its own process, enabling the reviewer to see which checks were affected by a change. The action supports sharing package state across multiple packages and provides features like audit reports and behavior tree visualization.
---


Version updated for **https://github.com/mvrahden/go-test** to version **v1.44.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/go-test-suites) to find the latest changes.

## Action Summary

gotest is an extension to Go's testing framework that converts Go structs into test suites, allowing for easier review and maintenance of tests. It runs each suite in its own process, enabling the reviewer to see which checks were affected by a change. The action supports sharing package state across multiple packages and provides features like audit reports and behavior tree visualization.

## What's Changed

## What's Changed
* The linter follows a suite method's helpers across the module, for every rule that judges what the method does by @mvrahden in https://github.com/mvrahden/go-test/pull/337
* Scenarios name the test this build leaves out, and the panel shows them as not in this build by @mvrahden in https://github.com/mvrahden/go-test/pull/338
* gotest loads packages under Go tip, and a suite whose import does not compile fails its build by @mvrahden in https://github.com/mvrahden/go-test/pull/340
* The teardown budget tests give a slow Windows runner time to start the fixture process by @mvrahden in https://github.com/mvrahden/go-test/pull/342
* --changed runs a package again when what its tests read changed, and forgets no pass by @mvrahden in https://github.com/mvrahden/go-test/pull/341
* The website speaks to people who work with coding agents, shows recorded runs and compares gotest with the alternatives by @mvrahden in https://github.com/mvrahden/go-test/pull/339
* The website shows how a deleted test can leave a passing suite and how to try gotest on one package by @mvrahden in https://github.com/mvrahden/go-test/pull/345
* Show how much of each suite ran, even when the package passed by @mvrahden in https://github.com/mvrahden/go-test/pull/348
* Explain when a saved suite pass can be reused locally by @mvrahden in https://github.com/mvrahden/go-test/pull/349
* Show when a passing test case runs fewer assertions by @mvrahden in https://github.com/mvrahden/go-test/pull/350
* Group affected callers and measured assertion losses by helper edit by @mvrahden in https://github.com/mvrahden/go-test/pull/351
* Show missing, new and moved rows between comparable suite runs by @mvrahden in https://github.com/mvrahden/go-test/pull/352
* Summarize audit findings and suggest a next step in the CLI by @mvrahden in https://github.com/mvrahden/go-test/pull/353
* Let the GitHub Action compare a saved base run with the current run by @mvrahden in https://github.com/mvrahden/go-test/pull/354
* Compare saved suite runs and rerun affected methods in VS Code by @mvrahden in https://github.com/mvrahden/go-test/pull/355
* Prepare the writing skill and golangci plugin for v1.44.0 by @mvrahden in https://github.com/mvrahden/go-test/pull/357
* Update dependencies, secure VS Code publishing and fix GitHub review links by @mvrahden in https://github.com/mvrahden/go-test/pull/358


**Full Changelog**: https://github.com/mvrahden/go-test/compare/v1.43.0...v1.44.0
