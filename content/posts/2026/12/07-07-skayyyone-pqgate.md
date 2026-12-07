---
title: pqgate PQC scanner
date: 2026-12-07 07:04:55 +00:00
tags:
  - skayyyone
  - GitHub Actions
draft: false
repo: https://github.com/skayyyone/pqgate
marketplace: https://github.com/marketplace/actions/pqgate-pqc-scanner
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **pqgate scans code, endpoints, and dependencies for quantum-vulnerable cryptography, automatically failing pull requests when new additions are detected. It helps ensure that projects remain secure against emerging quantum threats.**
---


Version updated for **https://github.com/skayyyone/pqgate** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqgate-pqc-scanner) to find the latest changes.

## Action Summary

**pqgate scans code, endpoints, and dependencies for quantum-vulnerable cryptography, automatically failing pull requests when new additions are detected. It helps ensure that projects remain secure against emerging quantum threats.**

## What's Changed

First public release of pqgate 🔐: find quantum-vulnerable cryptography before it ships.

Highlights
- Scans Python, JS/TS and C# source, lockfiles, certificates, keys and server configs
- Probes live TLS and SSH endpoints for cipher suites and key algorithms
- Outputs CycloneDX 1.6/1.7 CBOM and SARIF (shows up in GitHub code scanning)
- NIST IR 8547 and CNSA 2.0 policy packs with migration guidance (RSA/ECDSA → ML-KEM/ML-DSA)
- GitHub Action that fails a PR only on newly added risks

Install: download a binary below, or use the Action: skayyyone/pqgate@v0
Signed binaries for Linux, macOS and Windows (amd64/arm64). Licensed Apache-2.0.

Feedback and false-positive reports are very welcome. Please open an issue.
