---
title: PQC Inventory Scanner
date: 2026-12-05 14:37:56 +00:00
tags:
  - ozayyyy
  - GitHub Actions
draft: false
repo: https://github.com/ozayyyy/Jargon
marketplace: https://github.com/marketplace/actions/pqc-inventory-scanner
version: v1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Jargon GitHub Action scans a specified directory or file for cryptographic algorithms used in code, configurations, certificates, keys, Dockerfiles, CI configs, and dependency manifests to identify classical, hybrid, post-quantum, and deprecated crypto implementations, providing an inventory and classification of findings. The action outputs the results in human-readable format, JSON, or CSV, and can fail a GitHub workflow if high-severity vulnerabilities are detected.
---


Version updated for **https://github.com/ozayyyy/Jargon** to version **v1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqc-inventory-scanner) to find the latest changes.

## Action Summary

The Jargon GitHub Action scans a specified directory or file for cryptographic algorithms used in code, configurations, certificates, keys, Dockerfiles, CI configs, and dependency manifests to identify classical, hybrid, post-quantum, and deprecated crypto implementations, providing an inventory and classification of findings. The action outputs the results in human-readable format, JSON, or CSV, and can fail a GitHub workflow if high-severity vulnerabilities are detected.

## What's Changed

Scan a codebase for every cryptographic algorithm it uses, and report what needs migrating to post-quantum cryptography.

- Finds RSA, ECDSA, Ed25519, Diffie-Hellman, AES, ChaCha20, SHA, MD5, ML-KEM, ML-DSA, SLH-DSA and hybrid X25519MLKEM768 in code, configs, certificates, keys, Dockerfiles and CI configs.
- Reports each finding as classical, hybrid, post-quantum or deprecated, with a severity and a plain explanation.
- Fails the workflow when high-severity findings are present, MD5, SHA-1, RSA below 2048 bits, DSA, TLS 1.0 and 1.1, unless fail-on-high is set to false.
- Read-only, stdlib-only Python, no network, no telemetry, never prints private key material.

Usage:

```
- uses: ozayyyy/Jargon@v1
  with:
    path: .
    format: human
```
