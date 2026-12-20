---
title: aislop — AI Code Quality Gate
date: 2026-12-20 06:55:57 +00:00
tags:
  - scanaislop
  - GitHub Actions
draft: false
repo: https://github.com/scanaislop/aislop
marketplace: https://github.com/marketplace/actions/aislop-ai-code-quality-gate
version: v0.25.1
dependentsNumber: "42"
actionType: Composite
actionSummary: |
  **The aislop action automatically detects and scores AI-generated code slogs (narrative comments, swallowed exceptions, hidden fallbacks) in various programming languages. It provides a comprehensive suite of 50+ rules across 12 language targets (TypeScript, JavaScript, etc.), ensuring high-quality code without AI interference.**
---


Version updated for **https://github.com/scanaislop/aislop** to version **v0.25.1**.

- This action is used across all versions by **42** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aislop-ai-code-quality-gate) to find the latest changes.

## Action Summary

**The aislop action automatically detects and scores AI-generated code slogs (narrative comments, swallowed exceptions, hidden fallbacks) in various programming languages. It provides a comprehensive suite of 50+ rules across 12 language targets (TypeScript, JavaScript, etc.), ensuring high-quality code without AI interference.**

## What's Changed

## 0.25.1 (2026-12-19)

- Skip Rust linting when Clippy is missing and report the missing tool without starting Cargo.
- Retry rate-limited Maven Central downloads through a mirror while enforcing the pinned SHA-256 checksum.
- Update Biome to 2.6.11 and oxlint to 1.98.0.

