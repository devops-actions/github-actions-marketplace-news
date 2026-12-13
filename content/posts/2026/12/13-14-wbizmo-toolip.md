---
title: Toolip Security Policy
date: 2026-12-13 14:41:54 +00:00
tags:
  - wbizmo
  - GitHub Actions
draft: false
repo: https://github.com/wbizmo/toolip
marketplace: https://github.com/marketplace/actions/toolip-security-policy
version: v3.2.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Toolip is a local security scanner that automates the detection and prevention of vulnerabilities in software development stages. It provides features such as source code analysis, dependency management, secrets detection, supply-chain verification, and integration with various developer workflows to ensure secure development practices. The action allows users to scan for security issues without executing the code, enforce policies, and provide evidence through CycloneDX and SPDX SBOMs.
---


Version updated for **https://github.com/wbizmo/toolip** to version **v3.2.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/toolip-security-policy) to find the latest changes.

## Action Summary

Toolip is a local security scanner that automates the detection and prevention of vulnerabilities in software development stages. It provides features such as source code analysis, dependency management, secrets detection, supply-chain verification, and integration with various developer workflows to ensure secure development practices. The action allows users to scan for security issues without executing the code, enforce policies, and provide evidence through CycloneDX and SPDX SBOMs.

## What's Changed

# Toolip v3.2.1

Security for every stage of software development.

## Highlights

- Local-first scanning for source, secrets, configurations and exact dependency inventories.
- Expanded JavaScript and TypeScript AST analysis and malicious-content execution-chain detection.
- Signed advisory snapshots, vulnerability intelligence, package provenance and SBOM verification.
- Staged Git protection, pull request security diffs, policy gates, SARIF and CI integrations.
- Local editor diagnostics, read-only MCP, notification adapters and scoped external-vault operations.
- Large dependency graphs and independent-source analysis with bounded resource usage.

## Performance

The benchmark suite includes complete 500k and 1M npm dependency graphs, a complete million-source-file cold scorecard, and cumulative bounded stress through 10 million files. Bounded stress uses 100k-file shards with exact inventory verification and deterministic 0.2% security sampling. See [benchmarks](docs/BENCHMARKS.md) for timings, hardware and raw evidence.

## Install

```sh
npm install -g toolip@3.2.1
toolip self-test
```

Use Node.js 22.24.0+ or 24.24.0+. [Documentation](docs/INDEX.md) · [Changelog](CHANGELOG.md) · [GitHub Action](docs/GITHUB-ACTION.md).

Toolip v3.2.1 uses the PolyForm Noncommercial License 1.0.0. Commercial licensing is available; earlier MIT grants remain intact.

