---
title: ContextForge Local Pack Review
date: 2026-12-07 14:26:42 +00:00
tags:
  - skysheri
  - GitHub Actions
draft: false
repo: https://github.com/skysheri/ContextForge
marketplace: https://github.com/marketplace/actions/contextforge-local-pack-review
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `skysheri/ContextForge@v1.0.0` allows for local context reviews in CI without exporting a pack. It runs on pull requests, checks for sensitive content and budget constraints, and prints aggregate counts before exiting. The action does not interact with AI providers and focuses on deterministic byte limits and explainable change prioritization.
---


Version updated for **https://github.com/skysheri/ContextForge** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/contextforge-local-pack-review) to find the latest changes.

## Action Summary

The GitHub Action `skysheri/ContextForge@v1.0.0` allows for local context reviews in CI without exporting a pack. It runs on pull requests, checks for sensitive content and budget constraints, and prints aggregate counts before exiting. The action does not interact with AI providers and focuses on deterministic byte limits and explainable change prioritization.

## What's Changed

First public release.

- Task- and Git-change-aware file selection
- Exact byte budget, local review dashboard and hash-verified export
- Conservative sensitive-content exclusions
- No AI API, telemetry or automatic uploads
- CLI, synthetic examples, GitHub Action and 10 local tests

Requires Python 3.10+. Detection is heuristic; inspect packs before sharing.
