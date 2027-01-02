---
title: "harness-action"
date: 2027-01-02 02:29:05 +00:00
tags:
  - "maxgfr"
  - GitHub Actions
draft: false
repo: "https://github.com/maxgfr/harness-action"
marketplace: "https://github.com/marketplace/actions/harness-action"
version: "v2.5.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "The `harness-action` GitHub Action automates running an agent harness like OpenCode in your workflow with any model and provider, providing flexibility for Agent Skills. It securely runs the agent without exposing GitHub tokens and reports findings as annotations and SARIF, ensuring one output contract across different harnesses."
---


Version updated for **https://github.com/maxgfr/harness-action** to version **v2.5.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/harness-action) to find the latest changes.

## Action Summary

The `harness-action` GitHub Action automates running an agent harness like OpenCode in your workflow with any model and provider, providing flexibility for Agent Skills. It securely runs the agent without exposing GitHub tokens and reports findings as annotations and SARIF, ensuring one output contract across different harnesses.

## What's Changed

## [2.5.0](https://github.com/maxgfr/harness-action/compare/v2.4.27...v2.5.0) (2027-01-01)


### Features

* add the OpenClaude harness ([524e982](https://github.com/maxgfr/harness-action/commit/524e98289052afc5098b94f14ca55d6d1fc6db3e))


### Bug Fixes

* encode the branch name when looking for a commit that landed ([cfa9f51](https://github.com/maxgfr/harness-action/commit/cfa9f51734246aa8c1d92ea44b62302602c25be1))
* ignore the harness configuration of the repository below `tools: full` ([f74f868](https://github.com/maxgfr/harness-action/commit/f74f868527800293a4fe9e60d9b29e90e4368551))


### Continuous Integration

* give the live skill run an explicit output directory ([967823b](https://github.com/maxgfr/harness-action/commit/967823bd2eaf56dd13b76e7485ed7da7b12005b4))
