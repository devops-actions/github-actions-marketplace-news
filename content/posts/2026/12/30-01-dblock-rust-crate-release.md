---
title: Rust Crate Release
date: 2026-12-30 01:13:27 +00:00
tags:
  - dblock
  - GitHub Actions
draft: false
repo: https://github.com/dblock/rust-crate-release
marketplace: https://github.com/marketplace/actions/rust-crate-release
version: v0.9.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action automates the release process for Rust crates by using GitHub Actions to test, publish to crates.io, update a changelog, create Git tags, and generate GitHub Releases. It simplifies the release workflow by eliminating the need for custom release scripts or storing crates.io tokens.
---


Version updated for **https://github.com/dblock/rust-crate-release** to version **v0.9.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rust-crate-release) to find the latest changes.

## Action Summary

This GitHub Action automates the release process for Rust crates by using GitHub Actions to test, publish to crates.io, update a changelog, create Git tags, and generate GitHub Releases. It simplifies the release workflow by eliminating the need for custom release scripts or storing crates.io tokens.

## What's Changed

### Fixed

- [#113](https://github.com/dblock/rust-crate-release/pull/113): Remove a password with an encoded character, such as `%2F`, from the URLs of [files that a generated SBOM includes](docs/cli.md#include-your-own-files). The release published the password, or a part of it. When a password cannot be told from a path, the release now stops - [@dblock](https://github.com/dblock).
- [#114](https://github.com/dblock/rust-crate-release/pull/114): Refuse a new [channel build](docs/cli.md#pre-release-channels) of a commit without the code of the last release, with `branch-updates = "none"`. The build had a higher version than the release. See [UPGRADING](UPGRADING.md#090-to-091) - [@dblock](https://github.com/dblock).
- [#116](https://github.com/dblock/rust-crate-release/pull/116): Stop a release when a [hook](docs/releases.md#custom-hooks) or a project command makes a commit. The tag or the branch could get that commit. See [UPGRADING](UPGRADING.md#090-to-091) - [@dblock](https://github.com/dblock).
- [#117](https://github.com/dblock/rust-crate-release/pull/117): With `branch-updates = "pull-request"`, release after you rename the default branch, or from a maintenance branch that has the squashed or rebased pull request of the last release. The release stopped, because that pull request went to a branch with another name - [@dblock](https://github.com/dblock).
- [#118](https://github.com/dblock/rust-crate-release/pull/118): Limit the `os-release` files and package databases that a [generated SBOM](docs/cli.md#images-in-a-generated-sbom) reads from an image to 64 MiB each and 256 MiB together. Only the size of a layer was limited, to 2 GiB - [@dblock](https://github.com/dblock).
