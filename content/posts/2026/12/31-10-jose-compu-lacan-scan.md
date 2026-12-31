---
title: Lacan Scan
date: 2026-12-31 10:35:16 +00:00
tags:
  - jose-compu
  - GitHub Actions
draft: false
repo: https://github.com/jose-compu/lacan-scan
marketplace: https://github.com/marketplace/actions/lacan-scan
version: v12.7.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `jose-compu/lacan-scan@v12` is an AI-based security scanner designed to analyze repository folders and file traces for potential vulnerabilities. It automates the process of identifying sensitive information, malware, and other suspicious patterns in code repositories by running static analyses on changes or the entire repository. The action provides a robust solution for gating pull requests into main branches, reducing the risk of introducing insecure content.
---


Version updated for **https://github.com/jose-compu/lacan-scan** to version **v12.7.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lacan-scan) to find the latest changes.

## Action Summary

The GitHub Action `jose-compu/lacan-scan@v12` is an AI-based security scanner designed to analyze repository folders and file traces for potential vulnerabilities. It automates the process of identifying sensitive information, malware, and other suspicious patterns in code repositories by running static analyses on changes or the entire repository. The action provides a robust solution for gating pull requests into main branches, reducing the risk of introducing insecure content.

## What's Changed

AI-safety static scanner for Git repositories.

## 12.7.1

Maintenance patch with no change in findings, built with Crisp 1.18.0 (MSRV 1.90).

- **More of the scanner in Crisp (-1,243 net lines of Rust).** Migrated `flow.rs` (AIS301 LLM output to eval/exec/shell), `prompt.rs` (AIS104 untrusted data into system prompts), and `model_load.rs` (AIS203 model and dataset loads across Python, notebooks, and CLI scripts) from `crates/lacan_shim` into Crisp (`src/detect/flow.crp`, `src/detect/prompt.crp`, `src/detect/model_load.crp`), using Crisp 1.18 opaque Rust handles (`Ast`) and `set`/`map` state. Output is identical to v12.7.0 across all 121 fixture directories.
- **crates.io publishing.** Both `lacan_shim` 12.7.1 and `lacan-scan` 12.7.1 are published to crates.io (`cargo install lacan-scan --locked`).

## GitHub Action
```yaml
- uses: jose-compu/lacan-scan@v12
  with:
    path: .
    fail-on: HIGH
    output: sarif
    sarif-file: lacan.sarif
    version: "12"
    changed-only: "true"
    changed-base: "<pull_request.base.sha>"
```

Floating major tag `v12` tracks this release line (`v1`–`v11` remain for earlier rule sets). Pin `version: "12.7.1"` for a fixed binary. Drop `.lacan.toml` in the repo to skip false positives.


## What's Changed
* Release v12.7.1: Crisp 1.18.0 and migrate flow, prompt, and model_load to Crisp by @jose-compu in https://github.com/jose-compu/lacan-scan/pull/173


**Full Changelog**: https://github.com/jose-compu/lacan-scan/compare/v12.7.0...v12.7.1
