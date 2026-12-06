---
title: Trustify Dependency Analytics
date: 2026-12-06 22:32:18 +00:00
tags:
  - trustification
  - GitHub Actions
draft: false
repo: https://github.com/trustification/trustify-da-action
marketplace: https://github.com/marketplace/actions/trustify-dependency-analytics
version: v0.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action analyzes dependencies for vulnerabilities and license conflicts using Trustify, providing three operation modes: remediate, check, and generate SBOM. It supports automatic PR creation for vulnerability fixes in the remediate mode and reports findings with structured outputs for policy gates in the check mode.
---


Version updated for **https://github.com/trustification/trustify-da-action** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/trustify-dependency-analytics) to find the latest changes.

## Action Summary

This GitHub Action analyzes dependencies for vulnerabilities and license conflicts using Trustify, providing three operation modes: remediate, check, and generate SBOM. It supports automatic PR creation for vulnerability fixes in the remediate mode and reports findings with structured outputs for policy gates in the check mode.

## What's Changed

First public release of the Trustify Dependency Analytics GitHub Action.

Analyze dependencies for vulnerabilities and license conflicts using Trustify, and optionally remediate them.

## Modes

- **`check`** — analyzes dependencies, writes findings to the step summary, exposes counts as outputs, and optionally fails the build via `fail-on-critical`, `fail-on-high`, and `fail-on-license-conflicts`.
- **`remediate`** — opens or updates PRs with dependency updates for known vulnerabilities. Supports `dry-run`, labels, branch prefixes, and dependency/bundle grouping.
- **`sbom`** — generates CycloneDX SBOMs, one `.cdx.json` per discovered manifest, without calling the backend.

## Configuration

Values resolve in this order: action input > environment variable > `.trustify-da.yml` > default. The action walks up from the workspace to find `.trustify-da.yml`.

Supported ecosystems include Maven, Gradle (including `libs.versions.toml`), npm, Python, Go, and Cargo via the Trustify DA JavaScript client.

## Usage

```yaml
- name: Check dependencies
  uses: trustification/trustify-da-action@v0.1.0
  with:
    mode: check
    backend-url: https://trustify.example.com
    fail-on-critical: true
    fail-on-high: 5
```

See the [README](https://github.com/trustification/trustify-da-action#readme) for all inputs, outputs, required permissions, and configuration examples.

## Requirements

- `check` and `remediate` modes require a Trustify backend URL.
- `remediate` requires `contents: write` and `pull-requests: write` plus `GITHUB_TOKEN`.
- Runs on the `node24` action runtime.

