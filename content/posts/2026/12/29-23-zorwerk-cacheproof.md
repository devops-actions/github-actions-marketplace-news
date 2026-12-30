---
title: cacheproof
date: 2026-12-29 23:48:10 +00:00
tags:
  - zorwerk
  - GitHub Actions
draft: false
repo: https://github.com/zorwerk/cacheproof
marketplace: https://github.com/marketplace/actions/cacheproof
version: v0.3.5
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Cacheproof is a GitHub Action that identifies and measures performance issues in prompt caching systems. It compares two captured requests to find the first byte where they diverge, classifies this divergence based on seven rules (e.g., volatile-above-breakpoint), and calculates the cost of cache misses per call and per month. The tool helps users diagnose and optimize their caching strategies by identifying and mitigating common issues related to prompt evolution and caching behavior.
---


Version updated for **https://github.com/zorwerk/cacheproof** to version **v0.3.5**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cacheproof) to find the latest changes.

## Action Summary

Cacheproof is a GitHub Action that identifies and measures performance issues in prompt caching systems. It compares two captured requests to find the first byte where they diverge, classifies this divergence based on seven rules (e.g., volatile-above-breakpoint), and calculates the cost of cache misses per call and per month. The tool helps users diagnose and optimize their caching strategies by identifying and mitigating common issues related to prompt evolution and caching behavior.

## What's Changed

Find the byte that killed your prompt cache — and what it cost.

### What ships in 0.3.5

- **Offline, byte-exact prompt-cache linter** — compares two captured requests, finds the first byte that diverged, and prices the miss per call and per month. No API key, network, proxy, or telemetry.
- **7 rules** — `volatile-above-breakpoint`, `tool-order`, `retrieval-insert`, `instruction-prefix`, `template-swap`, `provider-reported-miss`, `unclassified-cached-change`.
- **Pricing for Anthropic, OpenAI, and DeepSeek** — dated, sourced public rates, including cache lifetimes and DeepSeek off-peak rates.
- **GitHub Actions CI gate** — fail on new prompt-cache misses, baseline known findings, and keep a JSON report on every run.
- **Zero runtime dependencies** — Node 20+, pure TypeScript CLI.

### Install

```bash
npm i -D cacheproof
npx cacheproof check samples/008.json samples/009.json --calls 18420 --model claude-sonnet-5-5
```

Docs and source: https://github.com/zorwerk/cacheproof
npm package: https://www.npmjs.com/package/cacheproof

**Full Changelog**: https://github.com/zorwerk/cacheproof/compare/v0.3.5...v0.3.5
