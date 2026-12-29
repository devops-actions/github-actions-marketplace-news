---
title: VERDICT Agent Gate
date: 2026-12-29 10:45:24 +00:00
tags:
  - legendghost17
  - GitHub Actions
draft: false
repo: https://github.com/legendghost17/verdict-ci
marketplace: https://github.com/marketplace/actions/verdict-agent-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The VERDICT GitHub Action automates the verification of AI agent tool calls and MCP servers to catch broken schemas, unauthorized sequences, secret/PII leaks, budget spikes, and prompt regressions before merging pull requests. It uses a deterministic approach to identify issues without relying on large language models or GPUs in CI pipelines.
---


Version updated for **https://github.com/legendghost17/verdict-ci** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/verdict-agent-gate) to find the latest changes.

## Action Summary

The VERDICT GitHub Action automates the verification of AI agent tool calls and MCP servers to catch broken schemas, unauthorized sequences, secret/PII leaks, budget spikes, and prompt regressions before merging pull requests. It uses a deterministic approach to identify issues without relying on large language models or GPUs in CI pipelines.

## What's Changed

- docs: use PyPI install in README and ignore local build artifacts (df94b13)
- docs: add changelog and MIT license (0a3e5d2)
- feat: add reusable composite GitHub Action (30a8d33)
- ci: append VERDICT markdown report to GitHub step summary (3ab32d4)
- feat: finalize action.yml, ingest adapter, tests, and clean main (e5dfc0d)
- ci: gate on clean_traces fixture so workflow passes green (36feacc)
- feat: add MCP log ingest adapter, CI pytest gate, and README (cc1ef89)
- test: add engine unit tests and CI pytest step (9aad22f)
- feat: deterministic CI gate engine v0.1 (b9f224b)
