---
title: swift-llvm-cov
date: 2027-01-01 02:06:31 +00:00
tags:
  - CodebyCR
  - GitHub Actions
draft: false
repo: https://github.com/CodebyCR/swift-llvm-cov
marketplace: https://github.com/marketplace/actions/swift-llvm-cov
version: 0.3.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The swift-llvm-cov action automates Swift package code coverage reporting with one command. It measures test coverage and generates reports in various formats, including Markdown, HTML, LCOV, and JSON files. The action identifies which parts of your code are tested and provides visual indicators like badges and progress bars to help you understand the coverage status. It is particularly useful for ensuring that critical sections of your code are adequately tested.
---


Version updated for **https://github.com/CodebyCR/swift-llvm-cov** to version **0.3.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/swift-llvm-cov) to find the latest changes.

## Action Summary

The swift-llvm-cov action automates Swift package code coverage reporting with one command. It measures test coverage and generates reports in various formats, including Markdown, HTML, LCOV, and JSON files. The action identifies which parts of your code are tested and provides visual indicators like badges and progress bars to help you understand the coverage status. It is particularly useful for ensuring that critical sections of your code are adequately tested.

## What's Changed

Which target pulls the total down, and data from Xcode, C++ and other computers.

```sh
swift llvm-cov --fail-under-target-lines Core=95 --fail-under-target-lines Tool=60
```

- **Per target:** a package with several targets gets a line for each in the table, Markdown and JSON, and each can have its own limit.
- **Xcode, C++ and Rust:** `report --input` reads several files, names their parts with `--target-path` and finds data that was measured on another computer with `--path-prefix-map`. The common use cases have guides for Xcode projects and for C++ on Windows.
- **The number of Xcode:** `--line-counting llvm` counts lines like Xcode and `llvm-cov report`.
- **GitHub Action:** new inputs `fail-under-file-lines`, `fail-under-target-lines`, `input`, `target-path` and `path-prefix-map`.
- **Faster:** about half a second less per run.

For users of the library: `CoverageError` has two new cases, `nothingBelow` and `measuredTwice`.

## What's Changed
* Report and limit coverage per target, and read data from elsewhere by @CodebyCR in https://github.com/CodebyCR/swift-llvm-cov/pull/5


**Full Changelog**: https://github.com/CodebyCR/swift-llvm-cov/compare/0.2.0...0.3.0
