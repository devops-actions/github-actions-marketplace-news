---
title: docker-build-plus
date: 2027-01-01 18:14:37 +00:00
tags:
  - meysam81
  - GitHub Actions
draft: false
repo: https://github.com/meysam81/build-docker
marketplace: https://github.com/marketplace/actions/docker-build-plus
version: v1.8.0
dependentsNumber: "40"
actionType: Composite
actionSummary: |
  This GitHub Action automates the process of building and pushing Docker container images to ghcr.io in one step, handling common tasks such as cross-architecture builds using QEMU, caching layers in the GitHub Actions cache, and tagging with `docker/metadata-action`. It also supports signing and scanning the image for security and compliance. The action is designed to streamline the CI/CD pipeline for multi-architecture images on ghcr.io.
---


Version updated for **https://github.com/meysam81/build-docker** to version **v1.8.0**.

- This action is used across all versions by **40** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/docker-build-plus) to find the latest changes.

## Action Summary

This GitHub Action automates the process of building and pushing Docker container images to ghcr.io in one step, handling common tasks such as cross-architecture builds using QEMU, caching layers in the GitHub Actions cache, and tagging with `docker/metadata-action`. It also supports signing and scanning the image for security and compliance. The action is designed to streamline the CI/CD pipeline for multi-architecture images on ghcr.io.

## What's Changed

## [1.8.0](https://github.com/meysam81/build-docker/compare/v1.7.4...v1.8.0) (2026-12-14)


### Features

* input to skip QEMU setup ([#53](https://github.com/meysam81/build-docker/issues/53)) ([925bc6c](https://github.com/meysam81/build-docker/commit/925bc6c6ad75f6156e982f6a885cf775a9ccaff3))


### Bug Fixes

* **deps:** update docker/login-action action to v4.8.0 ([#44](https://github.com/meysam81/build-docker/issues/44)) ([25bbfde](https://github.com/meysam81/build-docker/commit/25bbfde6b4a6c597fa6f90cbd77ed5ff5f381390))
* **deps:** update docker/scout-action action to v1.30.0 ([#42](https://github.com/meysam81/build-docker/issues/42)) ([97b87a4](https://github.com/meysam81/build-docker/commit/97b87a493c3ace483042556136d3c6349e4e3c81))
* **deps:** update github/codeql-action action to v4.39.5 ([#43](https://github.com/meysam81/build-docker/issues/43)) ([8eb17cc](https://github.com/meysam81/build-docker/commit/8eb17cc59ac62049c24805330608c7bc1d90b918))
* **deps:** update moby/buildkit docker tag to v0.35.1 ([#45](https://github.com/meysam81/build-docker/issues/45)) ([12ae9b9](https://github.com/meysam81/build-docker/commit/12ae9b99a482587ccf4e24a7ba03e4cad07bb716))
* **deps:** update non-major dependencies ([dbc33e6](https://github.com/meysam81/build-docker/commit/dbc33e695f9e1f66340b68882acb18453b446a10))


### Build & Dependencies

* **deps:** update dependency @semantic-release/git to v11 ([#46](https://github.com/meysam81/build-docker/issues/46)) ([17d9d9f](https://github.com/meysam81/build-docker/commit/17d9d9f8139658bb4369d6b9abd23f2870889677))
* **deps:** update dependency semantic-release to v25 ([#47](https://github.com/meysam81/build-docker/issues/47)) ([a8c2d3e](https://github.com/meysam81/build-docker/commit/a8c2d3eed6deb2f888ce3028f8d9781e2888363f))
* **deps:** update pre-commit hooks ([#49](https://github.com/meysam81/build-docker/issues/49)) ([a51741c](https://github.com/meysam81/build-docker/commit/a51741c09a4f7e244da111320ea243d02d4d206e))
* **deps:** update zizmorcore/zizmor-action action to v0.9.1 ([bf7b56c](https://github.com/meysam81/build-docker/commit/bf7b56c166b6099b1723e947127575614172a310))


### CI

* release with release-please instead of semantic-release ([#57](https://github.com/meysam81/build-docker/issues/57)) ([7ba145e](https://github.com/meysam81/build-docker/commit/7ba145e6b0c2f783147a278f3580d5209604251c))


### Documentation

* rewrite the README for a reader with five seconds, add SECURITY.md ([#54](https://github.com/meysam81/build-docker/issues/54)) ([0ef86df](https://github.com/meysam81/build-docker/commit/0ef86df56615bfcb12390c20b202f1f80b935277))

