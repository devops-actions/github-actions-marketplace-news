---
title: Set up Tey
date: 2026-12-30 11:26:54 +00:00
tags:
  - kexhq
  - GitHub Actions
draft: false
repo: https://github.com/kexhq/setup-tey
marketplace: https://github.com/marketplace/actions/set-up-tey
version: v1.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `setup-tey` GitHub Action automates the installation of Tey and its Kex toolchain from published release archives, which are then put on the system's PATH and cached between runs. It solves problems related to long installation times with Homebrew by providing a fast and efficient way to set up Tey for development and testing tasks in CI workflows.
---


Version updated for **https://github.com/kexhq/setup-tey** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-tey) to find the latest changes.

## Action Summary

The `setup-tey` GitHub Action automates the installation of Tey and its Kex toolchain from published release archives, which are then put on the system's PATH and cached between runs. It solves problems related to long installation times with Homebrew by providing a fast and efficient way to set up Tey for development and testing tasks in CI workflows.

## What's Changed

- Erlang is installed with [setup-beam](https://github.com/erlef/setup-beam), and not with `apt-get` or Homebrew. It's faster, and doesn't depend on Ubuntu's servers.
- You get Erlang/OTP 29 by default. Before, it was the version of Ubuntu or Homebrew. Choose another one with `otp-version`.
- `otp-version` is also an output, like `29.2.1`.
- The action can run `tey install`, `tey build` and `tey test` too, with the settings `install`, `build` and `test`, and options for each. By default it runs none of them.

If your machine already has Erlang and you want to keep it, set `erlang: false`.

