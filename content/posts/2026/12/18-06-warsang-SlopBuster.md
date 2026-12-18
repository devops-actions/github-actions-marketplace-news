---
title: SlopBuster
date: 2026-12-18 06:54:40 +00:00
tags:
  - warsang
  - GitHub Actions
draft: false
repo: https://github.com/warsang/SlopBuster
marketplace: https://github.com/marketplace/actions/slopbuster
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  SlopBuster is an automated testing and quality assurance tool that helps developers catch bugs before they reach production by enforcing a series of thirteen checks on their codebase. It ensures that changes are well-documented, rules are followed, linters run correctly, and the software behaves as expected across different environments. The tool uses AI to generate check commands for each capability, providing a robust solution for maintaining high-quality code.
---


Version updated for **https://github.com/warsang/SlopBuster** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/slopbuster) to find the latest changes.

## Action Summary

SlopBuster is an automated testing and quality assurance tool that helps developers catch bugs before they reach production by enforcing a series of thirteen checks on their codebase. It ensures that changes are well-documented, rules are followed, linters run correctly, and the software behaves as expected across different environments. The tool uses AI to generate check commands for each capability, providing a robust solution for maintaining high-quality code.

## What's Changed

## 0.2.0
SlopBuster now ships as a composite GitHub Action, so a repo can use it with `uses: warsang/SlopBuster@v0.2.0` and no install step.
- Composite GitHub Action in action.yml, with Node 22.18+ guard, text/json/sarif/markdown formats, and a smoke workflow asserting both a clean pass and a failure on an SB101 fixture.
- webui becomes the thirteenth capability: a browser suite per flow, a recorder, and the flows each change drove, checked at deep tier.
- Corpus sweep: `slopbuster sweep` reads the whole tree for ontology candidates and lane coverage.
- Pipeline, sweep, and related fixes from PRs #4, #5, #6 and #8.
- Node 22.18 or newer, no dependencies. Run `npx slopbuster check` locally, or use the Action in CI.
