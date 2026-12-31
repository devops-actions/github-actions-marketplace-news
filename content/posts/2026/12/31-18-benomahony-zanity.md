---
title: zanity check
date: 2026-12-31 18:29:31 +00:00
tags:
  - benomahony
  - GitHub Actions
draft: false
repo: https://github.com/benomahony/zanity
marketplace: https://github.com/marketplace/actions/zanity-check
version: v0.8.6
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  zanity is a fast, deterministic tool that checks code written by people and agents to find mistakes that survive common code smells. It parses each file once with tree-sitter and runs every rule in a single pass, checking Python, TypeScript, JavaScript, Go, Rust, Java, C#, Swift, Lua, Kotlin, Odin, Blood, and Zig for errors such as missing assertions, unbounded loops, misleading error messages, and repeated code. It provides detailed reports of errors and warnings, helping developers identify and fix issues early in the development process without introducing new bugs.
---


Version updated for **https://github.com/benomahony/zanity** to version **v0.8.6**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/zanity-check) to find the latest changes.

## Action Summary

zanity is a fast, deterministic tool that checks code written by people and agents to find mistakes that survive common code smells. It parses each file once with tree-sitter and runs every rule in a single pass, checking Python, TypeScript, JavaScript, Go, Rust, Java, C#, Swift, Lua, Kotlin, Odin, Blood, and Zig for errors such as missing assertions, unbounded loops, misleading error messages, and repeated code. It provides detailed reports of errors and warnings, helping developers identify and fix issues early in the development process without introducing new bugs.

## What's Changed

- Set the limits of --infer, --semantic and the language server in zanity.toml (9eb4808)
- Keep the language server's limits with the rest of zanity's (ef689c1)
- Skip what one file or name has no room for, instead of stopping the run (77759a6)
