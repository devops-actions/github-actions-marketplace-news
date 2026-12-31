---
title: RuntimeTriage
date: 2026-12-31 02:54:19 +00:00
tags:
  - CristianFPS101
  - GitHub Actions
draft: false
repo: https://github.com/CristianFPS101/RuntimeTriage
marketplace: https://github.com/marketplace/actions/runtimetriage
version: v0.1.0-beta.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  RuntimeTriage automates the detection of version mismatches between project requirements and runtime tools on PATH, package managers, environment declarations, and GitHub Actions. It identifies discrepancies such as conflicting Node.js pins with required engines or missing Python versions, providing actionable insights to resolve issues. The tool is designed to be user-friendly and runs locally without executing repository scripts.
---


Version updated for **https://github.com/CristianFPS101/RuntimeTriage** to version **v0.1.0-beta.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/runtimetriage) to find the latest changes.

## Action Summary

RuntimeTriage automates the detection of version mismatches between project requirements and runtime tools on PATH, package managers, environment declarations, and GitHub Actions. It identifies discrepancies such as conflicting Node.js pins with required engines or missing Python versions, providing actionable insights to resolve issues. The tool is designed to be user-friendly and runs locally without executing repository scripts.

## What's Changed

RuntimeTriage checks Python and Node.js runtime requirements against local tools and GitHub Actions. This prerelease introduces a reusable Action for Python, JavaScript and TypeScript projects.

### Try it in a GitHub-hosted job

Use `contents: read`. Set up the runtimes you want to inspect before the scan. No separate RuntimeTriage installation is required.

```yaml
steps:
  - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1
    with:
      persist-credentials: false
  - uses: CristianFPS101/RuntimeTriage@4dd15bf9433e8ac0666461968e3a00792f6667e4
    with:
      path: '.'
      mode: report
```

The Action checks the pinned SHA-256 and GitHub build attestation before execution. It writes JSON, Markdown and diagnostic counts. Report uploads are opt-in. Switch to `mode: enforce` to fail on confirmed errors. An unresolved expression can still produce `UNKNOWN`. Setup and integrity failures always stop the step.

### Install the CLI

Download the matching executable below or use Go 1.25 or newer.

```sh
go install github.com/CristianFPS101/RuntimeTriage/cmd/runtimetriage@v0.1.0-beta.2
runtimetriage scan --summary
```

Use [the verification instructions](https://github.com/CristianFPS101/RuntimeTriage/blob/v0.1.0-beta.2/docs/RELEASE.md#verify-a-download) with `SHA256SUMS`, `PROVENANCE.json` and `attestation.jsonl`. Rename the binary to `runtimetriage` or `runtimetriage.exe`. On Linux and macOS, run `chmod +x runtimetriage`.

### Coverage and limitations

Native source and integration jobs cover Windows AMD64, Linux AMD64 and macOS ARM64. Linux ARM64, Windows ARM64 and macOS AMD64 receive cross-build verification only. Prepublication Action tests use the earlier signed CLI while the new release is unavailable. The scanner supports a subset of workflow expressions, package managers and runtime launchers. Review reports before sharing.

[Action guide](https://github.com/CristianFPS101/RuntimeTriage/blob/v0.1.0-beta.2/docs/ACTION.md) · [Three internal examples](https://github.com/CristianFPS101/RuntimeTriage/tree/v0.1.0-beta.2/examples/action) · [Download the 30-second demo](https://github.com/CristianFPS101/RuntimeTriage/raw/v0.1.0-beta.2/docs/media/runtimetriage.mp4) · [Welcome discussion](https://github.com/CristianFPS101/RuntimeTriage/discussions/7)
