---
title: PQC Readiness Audit (CBOM + SARIF)
date: 2026-12-30 10:19:04 +00:00
tags:
  - lamaaguilar9-web
  - GitHub Actions
draft: false
repo: https://github.com/lamaaguilar9-web/pqc-audit
marketplace: https://github.com/marketplace/actions/pqc-readiness-audit-cbom-sarif
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `pqc-audit` is a deterministic and 100% offline tool designed to scan web3 and backend repositories for Post-Quantum Cryptography (PQC) vulnerabilities. It separates threat models from negative evidence, allowing for a detailed assessment of cryptographic components. The action supports various programming languages and frameworks, including Solidity, Rust, JavaScript, and Python. Key features include generating CycloneDX 1.6 CBOMs, SARIF 2.1.0 files for native GitHub Code Scanning integration, and deterministic PR comments indicating threat models, risk scores, and coverage limitations. The action is designed to be lightweight, with a focus on security without unnecessary overhead.
---


Version updated for **https://github.com/lamaaguilar9-web/pqc-audit** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pqc-readiness-audit-cbom-sarif) to find the latest changes.

## Action Summary

The GitHub Action `pqc-audit` is a deterministic and 100% offline tool designed to scan web3 and backend repositories for Post-Quantum Cryptography (PQC) vulnerabilities. It separates threat models from negative evidence, allowing for a detailed assessment of cryptographic components. The action supports various programming languages and frameworks, including Solidity, Rust, JavaScript, and Python. Key features include generating CycloneDX 1.6 CBOMs, SARIF 2.1.0 files for native GitHub Code Scanning integration, and deterministic PR comments indicating threat models, risk scores, and coverage limitations. The action is designed to be lightweight, with a focus on security without unnecessary overhead.

## What's Changed

## What's Changed in `v0.2.0`

### Solidity Detection Fixes & New Rules (`SIG-HIGH` / `FORGERY_AT_CRQC`)
- **Fixed `ECDSA` library & relative-import false negative (`PQC-SOL-001`, `PQC-SOL-002`):** stopped skipping `ecrecover` inside `library ECDSA`, added relative/remapped import resolution (`./ECDSA.sol`, `../../utils/cryptography/...`), added `*Calldata` variants (`recoverCalldata`, `tryRecoverCalldata`), and detected inline assembly `0x01` ecrecover precompile calls (`0x80` input) with zero false positives on comments or unused imports.
- **Added 4 production Solidity classical-signature rules:**
  - `PQC-SOL-004`: `P256` (`secp256r1`) library verification and RIP-7212 (`0x100`) precompile `staticcall`.
  - `PQC-SOL-005`: `RSA` (`pkcs1Sha256` / PKCS#1 v1.5 signature verification).
  - `PQC-SOL-006`: `WebAuthn` (`verify` / P-256 passkey assertion verification).
  - `PQC-SOL-007`: `EIP712` (`_hashTypedDataV4` and `is EIP712` typed-data signing domains).

### Artifact Improvements (CBOM & SARIF)
- **CycloneDX 1.6 CBOM (`cbom.json`):** deduplicated primitives appearing in both production and test files (e.g., `Keccak-256`, `ECDSA-secp256k1`) into a single production component with `pqc-audit:test_occurrences` metadata and highest-severity `exposure_class` selection, preserving `scope: "excluded"` for strictly test-only assets.
- **SARIF 2.1.0 (`results.sarif`):** added deterministic `(rule_id, path, line)` result deduplication while continuing to emit actionable production findings (`KEX-CRIT`, `CFG-HIGH`, `SIG-HIGH`, `SIG-MED`) and omitting `NONE` / `test_only` items.

