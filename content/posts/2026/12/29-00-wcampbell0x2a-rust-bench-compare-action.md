---
title: Rust Bench Compare PRs
date: 2026-12-29 00:36:55 +00:00
tags:
  - wcampbell0x2a
  - GitHub Actions
draft: false
repo: https://github.com/wcampbell0x2a/rust-bench-compare-action
marketplace: https://github.com/marketplace/actions/rust-bench-compare-prs
version: v1.3.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action compares the benchmark results of a pull request with those of the base branch using Rust's criterion.rs or gungraun benchmarks. It builds and benchmarks both branches on the same runner, ensuring hardware consistency. The action supports two harnesses: criterion (default) and gungraun (for Linux only). It provides options to specify the directory, packages, benchmark targets, features, and default features, and compares them with the specified branch or base branch.
---


Version updated for **https://github.com/wcampbell0x2a/rust-bench-compare-action** to version **v1.3.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rust-bench-compare-prs) to find the latest changes.

## Action Summary

This GitHub Action compares the benchmark results of a pull request with those of the base branch using Rust's criterion.rs or gungraun benchmarks. It builds and benchmarks both branches on the same runner, ensuring hardware consistency. The action supports two harnesses: criterion (default) and gungraun (for Linux only). It provides options to specify the directory, packages, benchmark targets, features, and default features, and compares them with the specified branch or base branch.

## What's Changed

## Changed behavior

* The action now keeps one benchmark comment for each PR. The first result for a
  new push replaces the results of the previous push, and the action deletes its
  older benchmark comments on that PR. To get a new comment for each push, as in
  v1.2.0, set `singleComment: false`.

## Added

* `singleComment` input, which is `true` by default.
* `artifactName` input. If you set it, the action publishes the full report to the
  **Artifacts** tab of the PR under that name. The job needs the
  `pull-requests: write` permission. Pull request artifacts are in public preview
  on GitHub.
* `artifact-number` output, which gives the number of the published artifact.
