---
title: CryptoRot Post-Quantum Check
date: 2026-12-06 06:39:38 +00:00
tags:
  - rock3rzz
  - GitHub Actions
draft: false
repo: https://github.com/rock3rzz/cryptorot
marketplace: https://github.com/marketplace/actions/cryptorot-post-quantum-check
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action scans a repository for weak cryptographic keys and algorithms in Python code before 2035. It helps identify deprecated and broken cryptographic implementations in open-source projects, ensuring compliance with security standards and preventing vulnerabilities from being introduced into the codebase.
---


Version updated for **https://github.com/rock3rzz/cryptorot** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cryptorot-post-quantum-check) to find the latest changes.

## Action Summary

The GitHub Action scans a repository for weak cryptographic keys and algorithms in Python code before 2035. It helps identify deprecated and broken cryptographic implementations in open-source projects, ensuring compliance with security standards and preventing vulnerabilities from being introduced into the codebase.

## What's Changed

First release of the CryptoRot GitHub Action.

It scans a repository's Python code for RSA, elliptic curves, DH, SHA-1, MD5, ECB mode, hardcoded keys and undersized keys. Every finding gets a fix-by year and the standard behind it.

Two modes:
- gate: comments on the pull request and fails it when the change adds new weak or quantum-vulnerable cryptography.
- sarif: uploads every finding to the Security tab.

Usage and inputs are in the README. An API key from cryptorot.tech/account is optional and raises the daily limit.
