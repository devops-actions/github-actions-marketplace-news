---
title: git-warp-time
date: 2026-12-30 17:15:26 +00:00
tags:
  - alerque
  - GitHub Actions
draft: false
repo: https://github.com/alerque/git-warp-time
marketplace: https://github.com/marketplace/actions/git-warp-time
version: v1.1.0
dependentsNumber: "13"
actionType: Docker
actionSummary: |
  This GitHub Action automates the process of resetting file timestamps in a Git repository working directory to match the timestamp of the last commit that modified each file. It solves the problem of having outdated file timestamps and provides a CLI utility and Rust library to achieve this functionality, supporting options like including dirty files, ignored files, ignoring older files, and quiet mode for silent execution.
---


Version updated for **https://github.com/alerque/git-warp-time** to version **v1.1.0**.

- This action is used across all versions by **13** repositories.

## Action Type
This is a **Docker** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/git-warp-time) to find the latest changes.

## Action Summary

This GitHub Action automates the process of resetting file timestamps in a Git repository working directory to match the timestamp of the last commit that modified each file. It solves the problem of having outdated file timestamps and provides a CLI utility and Rust library to achieve this functionality, supporting options like including dirty files, ignored files, ignoring older files, and quiet mode for silent execution.

## What's Changed

Release v1.1.0

- (deps) Update libgit2, enables use on SHA256 repositories
