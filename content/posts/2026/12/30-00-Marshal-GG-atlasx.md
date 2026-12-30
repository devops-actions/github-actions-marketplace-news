---
title: atlasx check
date: 2026-12-30 00:53:11 +00:00
tags:
  - Marshal-GG
  - GitHub Actions
draft: false
repo: https://github.com/Marshal-GG/atlasx
marketplace: https://github.com/marketplace/actions/atlasx-check
version: v2026.12.10
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks for references in Markdown files that point to non-existent files in the repository, helping to identify broken links and ensure that documentation still points to valid resources. It ensures that builds stay green even if a file is moved or deleted, without affecting other parts of the documentation. The action runs quickly and provides clear feedback on which documents need updates after file changes.
---


Version updated for **https://github.com/Marshal-GG/atlasx** to version **v2026.12.10**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/atlasx-check) to find the latest changes.

## Action Summary

This GitHub Action checks for references in Markdown files that point to non-existent files in the repository, helping to identify broken links and ensure that documentation still points to valid resources. It ensures that builds stay green even if a file is moved or deleted, without affecting other parts of the documentation. The action runs quickly and provides clear feedback on which documents need updates after file changes.

## What's Changed

**Docs that change with the code.** A page says which code it describes, in a comment that does not show on it. A commit that changes that code without the page is refused.

```sh
atlasx hook         # check each commit
atlasx hook --try   # see that a commit is refused, without making one
```

- [Set it up in a repository](https://github.com/Marshal-GG/atlasx/blob/main/docs/01_guide/06_setting_it_up.md) goes through it step by step, in a new repository or an old one, with husky, lefthook, pre-commit or hooks of your own.
- With `new-only = true`, a commit answers only for what it brings, so a repository with old faults can start today.
- `atlasx pages --suggest` proposes which page describes the code that has none yet.
- Names are checked in eleven languages: Python, JavaScript, TypeScript, Dart, Rust, Kotlin, Go, Swift, Java, C and C++.
- Fewer false reports in docs that become a website.

Everything that changed is in the [changelog](https://github.com/Marshal-GG/atlasx/blob/main/CHANGELOG.md).

