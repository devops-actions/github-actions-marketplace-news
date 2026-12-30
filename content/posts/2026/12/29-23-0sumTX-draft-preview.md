---
title: Deploy Solana Devnet Preview
date: 2026-12-29 23:40:23 +00:00
tags:
  - 0sumTX
  - GitHub Actions
draft: false
repo: https://github.com/0sumTX/draft-preview
marketplace: https://github.com/marketplace/actions/deploy-solana-devnet-preview
version: v1.13.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Draft is a GitHub Action that checks Solana release compatibility by comparing deployment commands, CLI versions, and transaction readers. It allows developers to rehearse upgrades locally or on pull requests in devnet before they are deployed to mainnet. The action provides features like comparing old and new release commands, checking event layouts, and verifying successful calls. Draft also offers customization options for workflows and toolchains.
---


Version updated for **https://github.com/0sumTX/draft-preview** to version **v1.13.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/deploy-solana-devnet-preview) to find the latest changes.

## Action Summary

Draft is a GitHub Action that checks Solana release compatibility by comparing deployment commands, CLI versions, and transaction readers. It allows developers to rehearse upgrades locally or on pull requests in devnet before they are deployed to mainnet. The action provides features like comparing old and new release commands, checking event layouts, and verifying successful calls. Draft also offers customization options for workflows and toolchains.

## What's Changed

**Same program. Same upgrade. Different CLI.**

With `ExtendProgram` disabled on a local validator, Solana CLI 4.4.2 left the old build in place. CLI 4.5.2 installed the upgrade. Draft read back the bytes after each attempt.

### Check your release scripts

Run this from the root of a Git repo with Node.js 20 or later.

```sh
npx --yes github:0sumTX/draft-preview compat
```

Draft shows the file, the line and what to check next. The scan stays local. It reads source files and program headers without running your scripts. If you see a CLI version, confirm it with `solana --version` in the job that ships your program.

### See the six recorded runs

```sh
npx --yes github:0sumTX/draft-preview compat --demo
```

We enlarged a test program from 15,960 to 315,944 bytes to force an upgrade that needed more space. Automatic resizing was on. [Anza’s CLI change](https://github.com/anza-xyz/agave/pull/15899) skips the extra extension in that case. [See the results and the one-flag control](https://github.com/0sumTX/draft-preview/tree/v1.13.0/examples/hello).

### Did your change break the upgrade?

[Rehearse both commands](https://github.com/0sumTX/draft-preview/blob/v1.13.0/GUIDE.md#compare-release-commands) with `runtime --base` and `--test`. Draft distinguishes a **new regression** from an **existing failure** or a **fix**. Add `--fail-on-regression` to block new local regressions in CI.

[Ubuntu CI](https://github.com/0sumTX/draft-preview/actions/runs/52624307931) checked installation on local validators. Confirm activation on your target cluster separately and run your application tests.

