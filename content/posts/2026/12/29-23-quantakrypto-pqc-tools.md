---
title: quantakrypto Quantum Readiness Scan
date: 2026-12-29 23:52:19 +00:00
tags:
  - quantakrypto
  - GitHub Actions
draft: false
repo: https://github.com/quantakrypto/pqc-tools
marketplace: https://github.com/marketplace/actions/quantakrypto-quantum-readiness-scan
version: v0.13.0
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates the detection of quantum-vulnerable cryptographic vulnerabilities in codebases across various programming languages using tools like qScan and Sieve. It integrates with CI/CD pipelines to ensure that only new vulnerabilities are identified and reported, helping maintain post-quantum readiness. The action writes SARIF for code scanning uploads and fails builds on the first instance of a new vulnerability found, providing comprehensive security assurance.
---


Version updated for **https://github.com/quantakrypto/pqc-tools** to version **v0.13.0**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quantakrypto-quantum-readiness-scan) to find the latest changes.

## Action Summary

This GitHub Action automates the detection of quantum-vulnerable cryptographic vulnerabilities in codebases across various programming languages using tools like qScan and Sieve. It integrates with CI/CD pipelines to ensure that only new vulnerabilities are identified and reported, helping maintain post-quantum readiness. The action writes SARIF for code scanning uploads and fails builds on the first instance of a new vulnerability found, providing comprehensive security assurance.

## What's Changed

qScan now shows which cryptography a project uses, how much of the project was scanned and what changed between scans. This release also fixes report redaction and incomplete scan handling.

### Inventory and comparison

- Include independently observed assets and exact PQC parameter sets in CycloneDX 1.6. Export and verify crypto-agility v2 manifests while retaining v1 as the default.
- Compare saved scans and distinguish confirmed changes from differences in coverage or scope. Review skipped inputs and confidence levels before enforcing a coverage gate.
- Read dependency evidence from lockfiles and CycloneDX. Public lookups require explicit approval for the requested releases.
- Recognize more aliases, wrappers and key operations across eight languages. Use Node 24.8 or newer for native recognition of all three supported PQC public key families.

### Developer tools

- Extend detection with local JSON rules or trusted parser callbacks in the host application.
- Review remediation plans offline and apply only the approved changes to matching file contents. Keep saved plans private because they contain replacement source.
- Install the attached `qscan-0.1.1.vsix` in VS Code with **Extensions → Install from VSIX**. The extension provides local diagnostics and a navigable inventory.
- Check the installed CLI version offline with `qscan --version`, `qremediate --version`, `qprobe --version` or `sieve --version`.

### Upgrading from 0.12

- Regenerate reports before sharing them. Older reports could include source snippets in inventory locations.
- Regenerate baselines to use occurrence counts and manifest-specific advisory identities. Legacy fingerprints accept one occurrence.
- Handle a null readiness score when qProbe reports `probeComplete: false`. Incomplete probes can no longer appear fully ready.
- Export pinned Python requirements for dependency auditing. A project with only `pyproject.toml` needs an exported requirements file.

[Feature guides](https://github.com/quantakrypto/pqc-tools/tree/v0.13.0/docs/roadmap-features) · [Changelog](https://github.com/quantakrypto/pqc-tools/blob/v0.13.0/CHANGELOG.md) · [Full changes](https://github.com/quantakrypto/pqc-tools/compare/v0.12.0...v0.13.0)

The six npm archives and the VS Code extension are included below. Download `SHA256SUMS` alongside the files to verify their checksums.

