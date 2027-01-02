---
title: "Release Baton"
date: 2027-01-02 09:51:18 +00:00
tags:
  - "release-mate"
  - GitHub Actions
draft: false
repo: "https://github.com/release-mate/action"
marketplace: "https://github.com/marketplace/actions/release-baton"
version: "v1.3.0"
dependentsNumber: "3"
actionType: "Composite"
actionSummary: "The Release Mate Action automates the process of creating pull requests for new versions of your software using GitHub Apps and installation tokens, providing a more secure and scalable alternative to personal access tokens. It solves the issue of running release-please without leaking permissions across repositories by minting app-scoped tokens that expire after each workflow run. The action can be used as a reusable workflow or composite action in consumer repositories, requiring specific organization secrets for authentication."
---


Version updated for **https://github.com/release-mate/action** to version **v1.3.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/release-baton) to find the latest changes.

## Action Summary

The Release Mate Action automates the process of creating pull requests for new versions of your software using GitHub Apps and installation tokens, providing a more secure and scalable alternative to personal access tokens. It solves the issue of running release-please without leaking permissions across repositories by minting app-scoped tokens that expire after each workflow run. The action can be used as a reusable workflow or composite action in consumer repositories, requiring specific organization secrets for authentication.

## What's Changed

## [1.3.0](https://github.com/release-mate/action/compare/v1.2.0...v1.3.0) (2027-01-02)


### Features

* Add all_outputs for per-package release details ([#43](https://github.com/release-mate/action/issues/43)) ([d42e5c3](https://github.com/release-mate/action/commit/d42e5c37d0f0bd58657ac5d20a3036202e498582))


### Bug Fixes

* Correct input and output descriptions ([#41](https://github.com/release-mate/action/issues/41)) ([ac41098](https://github.com/release-mate/action/commit/ac41098b1304d3582bb599f99cfc20c8ddc11277))
* **setup:** Find newly installed tools when wiring git hooks ([#32](https://github.com/release-mate/action/issues/32)) ([b16a18f](https://github.com/release-mate/action/commit/b16a18fd7891eea082063fb199820dbb71ad395f))
