---
title: Set up Sable
date: 2026-12-31 09:29:51 +00:00
tags:
  - Rikarin
  - GitHub Actions
draft: false
repo: https://github.com/Rikarin/Sable
marketplace: https://github.com/marketplace/actions/set-up-sable
version: v0.30.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Sable action compiles and runs the provided Sable code, handling errors like negative side lengths in square calculations and printing shapes' descriptions along with their total area. It automates the process of compiling and executing Sable programs using LLVM, making it easier to integrate into development workflows for systems programming.
---


Version updated for **https://github.com/Rikarin/Sable** to version **v0.30.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/set-up-sable) to find the latest changes.

## Action Summary

The Sable action compiles and runs the provided Sable code, handling errors like negative side lengths in square calculations and printing shapes' descriptions along with their total area. It automates the process of compiling and executing Sable programs using LLVM, making it easier to integrate into development workflows for systems programming.

## What's Changed

One fix over 0.30.0. Anyone who builds with `--shared-libraries` should update and build again, the programs and the libraries alike.

- **Heap corruption in safe code with `--shared-libraries` (#6706).** A program that called a generic `async` function of a library, `UnixStream.connect` for one, could make that call's frame smaller than the library's code needs, and what came after it in memory was overwritten. The program's code and the library's now always agree. Seen on Linux, aarch64 and x86_64. Programs built without `--shared-libraries` are not known to be affected.

Everything new since 0.29.0 is in the notes of [0.30.0](https://github.com/Rikarin/Sable/releases/tag/v0.30.0).

## Changes

- The start, resume and drop of an async function are of one image (fixes #6706)
- The bootstrap pin is 0.30.0, the release just made: compiler/ is built by it and may use what it has

**Full changelog**: https://github.com/Rikarin/Sable/compare/v0.30.0...v0.30.1


