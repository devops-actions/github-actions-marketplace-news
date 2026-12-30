---
title: ChunkDiff RAG Chunking Regression Gate
date: 2026-12-29 23:44:27 +00:00
tags:
  - Smartkamel
  - GitHub Actions
draft: false
repo: https://github.com/Smartkamel/chunkdiff
marketplace: https://github.com/marketplace/actions/chunkdiff-rag-chunking-regression-gate
version: v0.2.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `chunkdiff` is a zero-dependency RAG chunking and retrieval debugger with CLI evaluation, CI regression gates, and an interactive local web UI. It allows users to measure and diff chunking strategies side-by-side on their own docs in under a second on CPU without mandatory dependencies. The action provides 4 offset-exact chunkers, built-in pure-Python retrievers, standard IR metrics, CI regression gates, and an interactive local web studio for tweaking Strategy A vs Strategy B.
---


Version updated for **https://github.com/Smartkamel/chunkdiff** to version **v0.2.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/chunkdiff-rag-chunking-regression-gate) to find the latest changes.

## Action Summary

`chunkdiff` is a zero-dependency RAG chunking and retrieval debugger with CLI evaluation, CI regression gates, and an interactive local web UI. It allows users to measure and diff chunking strategies side-by-side on their own docs in under a second on CPU without mandatory dependencies. The action provides 4 offset-exact chunkers, built-in pure-Python retrievers, standard IR metrics, CI regression gates, and an interactive local web studio for tweaking Strategy A vs Strategy B.

## What's Changed

Adds a composite GitHub Action (`action.yml`) for gating pull requests against RAG chunking and retrieval regressions in CI using zero mandatory dependencies (`Smartkamel/chunkdiff@v0.2.1`). Supports `eval`, `compare`, and `demo` modes with optional HTML report export.

