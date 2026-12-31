---
title: ceynox-watch
date: 2026-12-31 17:29:10 +00:00
tags:
  - CeyNova-Labs
  - GitHub Actions
draft: false
repo: https://github.com/CeyNova-Labs/ceynox-watch
marketplace: https://github.com/marketplace/actions/ceynox-watch
version: v0.2.8
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, **ceynox-watch**, automates the process of tracing and monitoring all activities performed by any command or AI agent. It records every program started, host connections, credentials accessed, and network communications made, providing detailed insights into what each action does to your system. The tool is particularly useful for developers who want to understand the full scope of actions taken by their scripts and AI agents without needing to delve into complex system call logs or configuration files.
---


Version updated for **https://github.com/CeyNova-Labs/ceynox-watch** to version **v0.2.8**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ceynox-watch) to find the latest changes.

## Action Summary

This GitHub Action, **ceynox-watch**, automates the process of tracing and monitoring all activities performed by any command or AI agent. It records every program started, host connections, credentials accessed, and network communications made, providing detailed insights into what each action does to your system. The tool is particularly useful for developers who want to understand the full scope of actions taken by their scripts and AI agents without needing to delve into complex system call logs or configuration files.

## What's Changed

## ceynox-watch 0.2.8

A small release: **the GitHub Action now gets through its first run when there is no baseline yet, and more Cargo build scripts are labelled with their crate.**

### Fixed

- **The action's first run.** When `baseline` named a file that did not exist yet, and `fail-on` was `new` or not set, the step failed before it ran the command. That is the setup the README suggests. The command now runs, and the baseline it writes is ready to commit. Thanks to [@ysfce](https://github.com/ysfce) for fixing it ([#47](https://github.com/CeyNova-Labs/ceynox-watch/pull/47)).
- **Labels for Cargo build scripts.** A crate with a build script under another name, such as `build = "build/main.rs"`, got no `[crate:<name>]` label. Neither did any build script in Cargo's newer build directory layout, which Cargo 1.100 uses. Both are now labelled, along with the programs they start. Thanks to [@piyushkumarr16](https://github.com/piyushkumarr16) for adding it ([#48](https://github.com/CeyNova-Labs/ceynox-watch/pull/48)).

### Worth knowing

- **If you use `--fail-on new` on a Cargo build:** baselines include the labels, so a build with newly labelled build scripts can fail once after upgrading. The same programs are listed with their crate, such as `cc [crate:my-crate]` where it was `cc`. Look over what is listed, then write the baseline again with 0.2.8.
- **Nothing else to update.** Every other baseline compares as before.

### Also

rustix is updated to 1.1.7 and libc to 0.2.192 ([#49](https://github.com/CeyNova-Labs/ceynox-watch/pull/49)). rustix 1.1.7 fixes three low-severity advisories, in functions ceynox-watch does not call.

### Upgrade

```sh
brew upgrade ceynox-watch
```

