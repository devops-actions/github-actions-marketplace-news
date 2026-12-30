---
title: Ouroboros Sentinel Security Audit
date: 2026-12-30 09:27:43 +00:00
tags:
  - nedjmekqr
  - GitHub Actions
draft: false
repo: https://github.com/nedjmekqr/ouroboros-sentinel
marketplace: https://github.com/marketplace/actions/ouroboros-sentinel-security-audit
version: v3.11.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `ouroboros-sentinel-security-audit` is a security audit tool that verifies the safety and integrity of codebases using Python AST analysis (10 checks) and TypeScript/JS analysis (6 checks), resulting in 16 rules. It includes a local stdio cryptographic MCP Rug-Pull Firewall (`sentinel-proxy`) and a SARIF 2.1.0 GitHub Action for automated security verification. The tool is also supported by an ECDSA P-256 security attestation oracle, which is offline-verifiable using an ES256 JWKS key. This action helps ensure the security of codebases in a reproducible manner and provides a transparent verification process through its DNS-verified GitHub Organization.
---


Version updated for **https://github.com/nedjmekqr/ouroboros-sentinel** to version **v3.11.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ouroboros-sentinel-security-audit) to find the latest changes.

## Action Summary

The GitHub Action `ouroboros-sentinel-security-audit` is a security audit tool that verifies the safety and integrity of codebases using Python AST analysis (10 checks) and TypeScript/JS analysis (6 checks), resulting in 16 rules. It includes a local stdio cryptographic MCP Rug-Pull Firewall (`sentinel-proxy`) and a SARIF 2.1.0 GitHub Action for automated security verification. The tool is also supported by an ECDSA P-256 security attestation oracle, which is offline-verifiable using an ES256 JWKS key. This action helps ensure the security of codebases in a reproducible manner and provides a transparent verification process through its DNS-verified GitHub Organization.

## What's Changed

**Immutable Release Commit SHA:** `5522e530b066615cde407c86e791ab934de8ef1a`

### What's New in v3.11.1
- **Zero-Dependency Air-Gapped DSSE / ES256 Verifier (`docs/verify_offline.py`):** Pure Python stdlib NIST P-256 ECDSA + DSSE PAE verifier validated in CI with `socket.socket` disabled across 4 real cases (`VALID`, `TAMPERED`, `EXPIRED`, `REVOKED` using live `github/github-mcp-server` nonce #317).
- **CycloneDX 1.5 SBOM (`sbom.cdx.json`):** Explicitly verifies **0 third-party runtime dependencies**.
- **SLSA Build Provenance (`actions/attest-build-provenance`):** Cryptographic GitHub Artifact Attestations generated automatically for every PyPI sdist & wheel.
- **Zero-Ambiguity Data-Flow & Network Egress Matrix:** Clearly distinguishes 100% offline `sentinel-proxy` / `verify_offline.py` from zero-retention TLS 1.3 Edge scans.
- **OpenSSF Scorecard `7.0/10` + GitHub CodeQL (Python):** Live neutral third-party supply-chain verification.

