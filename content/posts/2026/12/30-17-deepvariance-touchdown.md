---
title: Touchdown ref
date: 2026-12-30 17:54:19 +00:00
tags:
  - deepvariance
  - GitHub Actions
draft: false
repo: https://github.com/deepvariance/touchdown
marketplace: https://github.com/marketplace/actions/touchdown-ref
version: v0.11.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Touchdown is a coding agent that automates software development tasks such as writing code, running tests, and fixing errors. It solves problems related to maintaining and improving code quality by continuously testing and refining changes. Touchdown provides capabilities like refactoring, parallel execution of agents, support for various model providers, and the ability to record and compare test results across commits.
---


Version updated for **https://github.com/deepvariance/touchdown** to version **v0.11.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/touchdown-ref) to find the latest changes.

## Action Summary

Touchdown is a coding agent that automates software development tasks such as writing code, running tests, and fixing errors. It solves problems related to maintaining and improving code quality by continuously testing and refining changes. Touchdown provides capabilities like refactoring, parallel execution of agents, support for various model providers, and the ability to record and compare test results across commits.

## What's Changed

**Please update: this version closes ways around the sandbox.** They are in all earlier versions. On macOS, a command in the sandbox could get to write outside the project. On macOS and Linux, it could change what npm, uv, pip and Homebrew keep on your computer and run later, and the `.git` file of a linked worktree. The packages of Cargo, Go and some others [are still shared](docs/security.md#package-caches). We found this ourselves and know of no case where it was used.

- `touchdown ref` could say NO GOOD for a flaky test that has nothing to do with the change. Now it tests your files and the earlier commit again before it blames anybody. A test that gives two answers for the same code is not blamed, and a real break next to it is still NO GOOD. When something broke, the verdict takes longer: see [Flaky tests](docs/guide.md#the-ref)
- `touchdown ref` sees a real break beside a flaky test more often. It said NO CALL when the flaky test failed only in your folder or only in the clean copy. Now it tries that place again, and if the test passes there, it judges the others. For this it can try up to three more times in your folder. Tests that take longer than 20 seconds still end in NO CALL there
- Commands in the sandbox have package caches of their own in `~/.cache/touchdown/box`, and can only read yours for npm, uv, pip and Homebrew. The first install downloads packages again. What else changes, and how to empty the folder, is in [Package caches](docs/security.md#package-caches)

