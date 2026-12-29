---
title: Ouroboros Sentinel Security Audit
date: 2026-12-29 12:13:05 +00:00
tags:
  - nedjmekqr
  - GitHub Actions
draft: false
repo: https://github.com/nedjmekqr/ouroboros-sentinel
marketplace: https://github.com/marketplace/actions/ouroboros-sentinel-security-audit
version: v3.11.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Ouroboros Sentinel is a proprietary GitHub Action that automates security audits of code repositories using a deterministic set of security checks. It performs static analysis on Python and TypeScript/JavaScript files to detect potential vulnerabilities, such as hidden prompt injection or exfiltration directives. The tool also includes a local stdio cryptographic firewall (`sentinel-proxy`) for mitigating security risks related to system calls. This action supports SARIF 2.1.0 reports and provides offline-verifiable ECDSA P-256 attestation oracle using DNS-verified GitHub Organization `ouroboros-sentinel`.
---


Version updated for **https://github.com/nedjmekqr/ouroboros-sentinel** to version **v3.11.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ouroboros-sentinel-security-audit) to find the latest changes.

## Action Summary

Ouroboros Sentinel is a proprietary GitHub Action that automates security audits of code repositories using a deterministic set of security checks. It performs static analysis on Python and TypeScript/JavaScript files to detect potential vulnerabilities, such as hidden prompt injection or exfiltration directives. The tool also includes a local stdio cryptographic firewall (`sentinel-proxy`) for mitigating security risks related to system calls. This action supports SARIF 2.1.0 reports and provides offline-verifiable ECDSA P-256 attestation oracle using DNS-verified GitHub Organization `ouroboros-sentinel`.

## What's Changed

## Ouroboros Sentinel v3.11.0 — Layer-1 MCP Trust Standard & DSSE/in-toto v1 Passports

### Highlights
- **Layer-1 Pre-Flight Verification Standard:** Complementary upstream source verification and portable cryptographic evidence (`DSSE / in-toto v1` + `ES256` JWKS) designed for developers, procurement teams, and Layer-2/3 enterprise gateways (Runlayer, Noma Security, Lakera).
- **16 Deterministic Security Checks:** 10 Python AST + 6 TypeScript/JS checks (`CWE-22/78/89/94/502/639/798/862/918` + `MCP-POISON`).
- **MCP `2025-11-25` Parity:** 10 annotated tools (`get_audit_history`, `verify_certificate`, `check_revocation_status`, `submit_dispute_or_reaudit`, etc.), 6 resources, and 3 prompts.
- **Public Reproducible Accuracy Benchmark:** `https://github.com/ouroboros-sentinel/mcp-security-bench` (80 labeled Python/TS MCP fixtures; `100%` F1 / `0%` FPR black-box in public GitHub Actions vs Bandit `60.4%` F1 & Semgrep `28.6%` F1).
- **Live Signed Transparency Logs:** `/.well-known/jwks.json`, `/.well-known/revocations.json` (including live revocation of unsupported Go repo `#317`), `/.well-known/benchmark.json`, and `/api/v1/attestation/<org>/<repo>/dsse.json`.
- **Pinned CI Best Practice:** Always pin `uses: nedjmekqr/ouroboros-sentinel@v3.11.0` with `github/codeql-action/upload-sarif@v4`.

