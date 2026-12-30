---
title: ExecSurface
date: 2026-12-30 09:55:23 +00:00
tags:
  - AETHERXGLOBAL
  - GitHub Actions
draft: false
repo: https://github.com/AETHERXGLOBAL/execsurface
marketplace: https://github.com/marketplace/actions/execsurface
version: v1.0.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  ExecSurface is an action designed to help developers identify unintended changes in the execution surface of their applications. It compares the execution behavior before and after running a command, identifying new behaviors that were not present initially. This tool is particularly useful for CI pipelines and developer tools where source code review alone may not capture all runtime effects.
---


Version updated for **https://github.com/AETHERXGLOBAL/execsurface** to version **v1.0.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/execsurface) to find the latest changes.

## Action Summary

**Summary:**

ExecSurface is an action designed to help developers identify unintended changes in the execution surface of their applications. It compares the execution behavior before and after running a command, identifying new behaviors that were not present initially. This tool is particularly useful for CI pipelines and developer tools where source code review alone may not capture all runtime effects.

## What's Changed

# ExecSurface 1.0.1

**PUBLISHED STABLE RELEASE — INTERNALLY QUALIFIED BOUNDED**

[GitHub Release](https://github.com/AETHERXGLOBAL/execsurface/releases/tag/v1.0.1) · [Tagged source](https://github.com/AETHERXGLOBAL/execsurface/tree/v1.0.1) · [crates.io](https://crates.io/crates/execsurface/1.0.1) · [Public registry verification](https://github.com/AETHERXGLOBAL/execsurface/actions/runs/52709172156/job/163134253066)

This patch makes the result of a Linux `O_TMPFILE` observation explicit. A program can write an anonymous file successfully while the observer lacks enough identity information to compare it safely. In that case `learn` and `check` return **ERROR (2)** with a targeted diagnostic. An existing baseline remains intact.

## Try a controlled change

Use Linux x86_64 with native `ptrace`. The prebuilt archive and remote Action target Ubuntu 24.04 or a comparable glibc 2.39 environment. On Ubuntu 22.04, use the local Cargo build. Run the following from a checkout of `v1.0.1`.

```sh
cargo install execsurface --version '=1.0.1' --locked &&
test "$(execsurface --version)" = "execsurface 1.0.1" &&
bash scripts/try-execsurface.sh
```

You can also install the exact release from GitHub.

```sh
cargo install --git https://github.com/AETHERXGLOBAL/execsurface.git --tag v1.0.1 execsurface --locked
```

The example learns a command, adds an extra process and removes it. Expect **PASS → REVIEW → PASS** with unchanged baseline bytes. The optional `bash scripts/test-unnamed-file.sh "$(command -v execsurface)" 1.0.1` check requires Python 3, a C compiler and a filesystem that supports unnamed temporary files.

## Compatibility and evidence

The upgrade and rollback checks read profile-4 baselines in both directions between 1.0.0 and 1.0.1. Preserve Alpha.5 profile-3 baselines as historical evidence and explicitly learn and review a profile-4 baseline for current use. The Action channel `AETHERXGLOBAL/execsurface@v1` now points to the same source as `AETHERXGLOBAL/execsurface@v1.0.1`. Use the exact tag to pin this patch.

[Reviewed source](https://github.com/AETHERXGLOBAL/execsurface/pull/197) · [Regression records](https://github.com/AETHERXGLOBAL/execsurface/tree/97b8971fd0d3c25aaa3e4ed43d5755b931b4f58b/evidence/execsurface-1.0.1-20261230) · [Periodic public consumer checks](https://github.com/AETHERXGLOBAL/execsurface/actions/workflows/public-consumer-smoke.yml)

A PASS covers observed execution-surface drift only. Check the target command’s exit status separately. ExecSurface provides no sandbox or complete anonymous-file lifecycle guarantee. Independent external validation is not claimed.

## Verify this release

- Source commit [`7c6ff9324b7277d12ee7fd7f813150faea45c84a`](https://github.com/AETHERXGLOBAL/execsurface/commit/7c6ff9324b7277d12ee7fd7f813150faea45c84a)
- [Linux archive](https://github.com/AETHERXGLOBAL/execsurface/releases/download/v1.0.1/execsurface-v1.0.1-x86_64-unknown-linux-gnu.tar.gz) · [SHA-256 file](https://github.com/AETHERXGLOBAL/execsurface/releases/download/v1.0.1/execsurface-v1.0.1-x86_64-unknown-linux-gnu.tar.gz.sha256) · [Build provenance](https://github.com/AETHERXGLOBAL/execsurface/attestations/88798249)
- SHA-256 `3d79096a9de7f115fe5e7620bbd128a7a63fea6f80f01b879c15923ce4c86ad7`
- [Build and consumer workflow](https://github.com/AETHERXGLOBAL/execsurface/actions/runs/52709172156) · [Internal review](https://github.com/AETHERXGLOBAL/execsurface/tree/253c9fb0b9a50e3066d1e65f972d3ad0d02d44c9/evidence/qualification-1.0.1-20261230)

