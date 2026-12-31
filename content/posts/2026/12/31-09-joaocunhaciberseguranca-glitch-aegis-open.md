---
title: aegis-open Security Audit
date: 2026-12-31 09:24:35 +00:00
tags:
  - joaocunhaciberseguranca-glitch
  - GitHub Actions
draft: false
repo: https://github.com/joaocunhaciberseguranca-glitch/aegis-open
marketplace: https://github.com/marketplace/actions/aegis-open-security-audit
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Summary:** The `aegis-open` GitHub Action automates security audits, hardening, and monitoring tasks on Windows, Linux, or macOS systems without external dependencies, providing comprehensive reports including Secure-by-Default auditing, RBVM (Risk-based Vulnerability Management), cryptographic file integrity monitoring, anomaly hunting for persistence, volatility in memory scanning, and a 24/7 Behavioral NDR capability. The action is designed to enhance security posture while being zero-dependency and CPU-only.
---


Version updated for **https://github.com/joaocunhaciberseguranca-glitch/aegis-open** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-open-security-audit) to find the latest changes.

## Action Summary

**Summary:** The `aegis-open` GitHub Action automates security audits, hardening, and monitoring tasks on Windows, Linux, or macOS systems without external dependencies, providing comprehensive reports including Secure-by-Default auditing, RBVM (Risk-based Vulnerability Management), cryptographic file integrity monitoring, anomaly hunting for persistence, volatility in memory scanning, and a 24/7 Behavioral NDR capability. The action is designed to enhance security posture while being zero-dependency and CPU-only.

## What's Changed

First GitHub Marketplace release of aegis-open (v0.9.0 — v1.0 Release Candidate), awarded the Linux Foundation OpenSSF Best Practices Passing Badge (#19088).

Highlights
Reusable Zero-Dependency DevSecOps GitHub Action (action.yml): 24 offline white-box rules covering Dockerfile, docker-compose, Nginx, sshd_config, GitHub Actions CI, leaked secrets, OWASP account enumeration defense, and Python AST SAST with line-level OASIS SARIF 2.1.0 export.
CycloneDX 1.5 SBOM Generator (aegis-open sbom): EU CRA & NIS2 supply-chain compliance with zero third-party runtime dependencies.
Full Cyber Defense Platform: Cross-platform OS auditor (audit/harden/diff), RBVM (CVSS+EPSS+CISA KEV), streaming SHA-256 FIM (fim), live volatile memory & rootkit hunter (hunt), 24/7 behavioral NDR (ndr), unified ISO 27001/NIS2/MaGMa offline HTML GRC dossier (report), and read-only privacy-preserving Defensive MCP server (deploy/aegis_mcp_server.py).
Verification: 52/52 automated tests across Python 3.11–3.13, 0 Bandit SAST issues, 0 Ruff errors, AST-enforced zero-network core.
