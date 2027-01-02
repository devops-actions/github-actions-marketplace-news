---
title: "Lacan Scan"
date: 2027-01-02 09:47:13 +00:00
tags:
  - "jose-compu"
  - GitHub Actions
draft: false
repo: "https://github.com/jose-compu/lacan-scan"
marketplace: "https://github.com/marketplace/actions/lacan-scan"
version: "v12.7.4"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "**Purpose and Functionality:** Lacan Scan is a GitHub Action that automates the analysis of Git repositories using static AI techniques to detect security vulnerabilities. It focuses on file traces within repository folders, providing CI findings as SARIF files or CLI outputs.\n\n**Problem Solved/Task Automated:** The action helps gate pull requests into the main branch by identifying and reporting potential security issues in code changes. This ensures that only high-quality contributions are merged into the main branch, reducing the risk of vulnerabilities being introduced.\n\n**Key Capabilities:** Lacan Scan provides features for configuring scan parameters, skipping false positives using comments or configuration files, and generating SARIF reports for further analysis. It supports both GitHub Actions workflows and CI/CD pipelines to ensure consistent security checks across multiple repositories."
---


Version updated for **https://github.com/jose-compu/lacan-scan** to version **v12.7.4**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/lacan-scan) to find the latest changes.

## Action Summary

**Purpose and Functionality:** Lacan Scan is a GitHub Action that automates the analysis of Git repositories using static AI techniques to detect security vulnerabilities. It focuses on file traces within repository folders, providing CI findings as SARIF files or CLI outputs.

**Problem Solved/Task Automated:** The action helps gate pull requests into the main branch by identifying and reporting potential security issues in code changes. This ensures that only high-quality contributions are merged into the main branch, reducing the risk of vulnerabilities being introduced.

**Key Capabilities:** Lacan Scan provides features for configuring scan parameters, skipping false positives using comments or configuration files, and generating SARIF reports for further analysis. It supports both GitHub Actions workflows and CI/CD pipelines to ensure consistent security checks across multiple repositories.

## What's Changed

AI-safety static scanner for Git repositories.

## 12.7.4

Performance patch restoring scan speed and peak memory while keeping all migrated detectors in Crisp (Crisp 1.18.1), with no change in findings:

- **Cached regex matching.** `re_is_match`, `re_find_line`, and `re_find_lines` now reuse thread-local compiled `regex::Regex` instances without cloning the input text on each call, fixing the ~5.5x CPU regression introduced in v12.3.0 and v12.3.1 when regex-heavy detectors moved to Crisp.
- **Zero-allocation fast paths for AIS101 and AIS109.** `src/detect/decode.crp` and `src/detect/invisible.crp` skip whole-file character-vector and per-character string allocations when no HTML entities, Unicode tag characters, base64/hex candidates, or invisible characters are present, and bound HTML entity scanning to prevent quadratic behavior on large files. This fixes the 6-8x peak memory regression introduced in v12.3.3.
- **Single-read file loading and compact AST arena.** Each file is read once per scan instead of up to three times (`unscanned_reason_for`), and `crates/lacan_shim/src/ast.rs` stores tree-sitter node kinds and field names as static slices in flat contiguous pools while reusing a thread-local parser.
- **Measured on synthetic corpora.** On a ~1,500-file synthetic corpus, scan time drops from 141.21s (v12.7.3) and 25.91s (v12.2.0) to 4.46s (v12.7.4) with 40.2 MiB peak RSS (vs 38.0 MiB in v12.2.0). On a 5 MiB synthetic Jupyter notebook, scan time drops from 83.04s / 313.1 MiB (v12.7.3) to 0.10s / 39.6 MiB (v12.7.4, vs 9.20s / 40.1 MiB in v12.2.0). Output is byte-identical to v12.7.3 across all 124 fixture directories.
- **Daily benchmark alerting.** `ci-daily.yml` now compares against both the previous release (+10% threshold) and a fixed v12.2.0 reference (`scripts/bench_baseline.json`, 1.5x threshold), with a 900s per-scan cap so regressions alert promptly instead of hitting the job timeout.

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

Floating major tag `v12` tracks this release line (`v1` to `v11` remain for earlier rule sets). Pin `version: "12.7.4"` for a fixed binary. Drop `.lacan.toml` in the repo to skip false positives.


## What's Changed
* Release v12.7.4: fix scan speed and peak memory regressions by @jose-compu in https://github.com/jose-compu/lacan-scan/pull/178


**Full Changelog**: https://github.com/jose-compu/lacan-scan/compare/v12.7.3...v12.7.4
