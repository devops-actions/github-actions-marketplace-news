---
title: aegis-open Security Audit
date: 2027-01-01 18:04:43 +00:00
tags:
  - joaocunhaciberseguranca-glitch
  - GitHub Actions
draft: false
repo: https://github.com/joaocunhaciberseguranca-glitch/aegis-open
marketplace: https://github.com/marketplace/actions/aegis-open-security-audit
version: v1.0.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `aegis-open` GitHub Action is a lightweight, offline-first security auditor that combines various cybersecurity tools into one. It automates tasks such as auditing systems, hardening configurations, monitoring file integrity, hunting anomalies in memory and persistence, and analyzing network behavior. The action supports Windows, Linux, and macOS platforms and provides features like RBVM for security standards compliance, cryptographic file integrity monitoring, and persistent memory hunting.
---


Version updated for **https://github.com/joaocunhaciberseguranca-glitch/aegis-open** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-open-security-audit) to find the latest changes.

## Action Summary

The `aegis-open` GitHub Action is a lightweight, offline-first security auditor that combines various cybersecurity tools into one. It automates tasks such as auditing systems, hardening configurations, monitoring file integrity, hunting anomalies in memory and persistence, and analyzing network behavior. The action supports Windows, Linux, and macOS platforms and provides features like RBVM for security standards compliance, cryptographic file integrity monitoring, and persistent memory hunting.

## What's Changed

## `aegis-open v1.0.0` - General Availability (3-OS Empirically Lab-Validated)

`aegis-open` reaches **v1.0.0** after live empirical validation across **all three supported operating systems** - **Windows 11**, **Ubuntu 24.04 LTS + live Suricata (`6,715` events) + bare-metal Kali Linux**, and **macOS (stock Apple Python 3.9.6)** - while keeping a strictly **zero-dependency, zero-network Python 3.9+ core** (`< 30 MB` peak RSS, `0` core sockets).

### Key Capabilities
- **Out-of-the-Box Python 3.9+ Support:** Runs natively on stock Apple macOS Python 3.9.6, Ubuntu/Debian, and Windows with zero external runtime dependencies.
- **Secure-by-Default Auditor & Hardening (`audit`, `harden`, `diff`, `history`):** Cross-platform Windows (21 checks), Linux (9 checks), and macOS (7 checks), 0–100 Hardening Index, dry-run remediation scripts with estimated score gains & rollback, and CI regression gates.
- **RBVM (`rbvm`):** CVSS + FIRST.org EPSS + CISA KEV + Asset Context prioritization (`P0–P3` SLAs) with opt-in feed sync (`deploy/sync_threat_intel.py`).
- **Cryptographic FIM (`fim`):** Streaming `SHA-256` baselines in SQLite WAL (`--fail-on-change`).
- **Read-Only Persistence, Volatile Memory & Rootkit Hunter (`hunt`):** Windows `VirtualQueryEx` RWX + WMI/Tasks/Run/Unsigned Drivers, Linux `/proc` (`memfd`/deleted fileless execution, anonymous `rwxp`, hidden PIDs, SUID, LKM cross-view), macOS LaunchAgents/Daemons & SUID, and explicit blind-spot disclosure.
- **Lightweight Behavioral NDR (`ndr`):** Suricata, Wazuh & USB DLP correlation with Welford online baselines, 6 detectors, 24/7 `--watch` incremental mode, LAN multicast & OS connectivity-check calibration, and IoC export for `aegis-ioc-portal`.
- **Unified GRC Dossier (`report`), SARIF 2.1.0 & CycloneDX 1.5 SBOM (`sbom`):** ISO/IEC 27001:2022, NIS2 Art. 21(2), EU CRA & MaGMa 4-layer offline HTML executive reports with auto-fit SVG pivot graphs.
- **White-Box Config/IaC/AST Auditor (`code-audit`) & Reusable GitHub Action (`action.yml`):** 24 offline rules with line-level SARIF 2.1.0.
- **Privacy-Preserving Defensive MCP Server (`deploy/aegis_mcp_server.py`):** Pure-stdlib read-only `stdio` JSON-RPC 2.0 server with **investigation-scoped HMAC-SHA256 placeholders (`investigation_id`)** preserving cross-alert correlation within an investigation while preventing identifier reuse across unrelated cases.

### 3-OS Empirical Lab Benchmarks (`2026-12-31`)
- **Windows 11:** `audit` `5.27 s` (`0` SKIPPED, hardened `83 → 92/100`, Kali `nmap` confirmed `139/445` `open → filtered`), `hunt` `7.04 s` (`274` PIDs), SHA-256 FIM tamper `< 0.5 s`
- **Ubuntu 24.04 + Live Suricata + Bare-Metal Kali:** `audit` `29.9 MB` RSS (`0` sockets), `sudo hunt` `6.7 MB` RSS / `0.22 s` CPU (`319` PIDs, `0` denied, `0` FP), `ndr` (`6,715` live Suricata events) `6.7 MB` RSS / `0.12 s` CPU (`0` sockets); live hits: `PERS-LNX-SUID`, `MEM-LNX-MEMFD`, `NDR-SCAN-01` (10/10 Kali ports in 9s), `NDR-DEST-01`
- **macOS (stock Apple Python 3.9.6):** `audit` `3.64 s` / `20.5 MB` RSS (`0` messages), `hunt` `2.34 s` / `15.4 MB` RSS (`395` PIDs), SHA-256 FIM (`T1554`), CycloneDX 1.5 SBOM & GRC HTML/SARIF verified
- **Quality & Security:** **55/55** `unittest` passing across Python 3.11–3.13 · **0** Bandit issues (`7,242` LOC) · **0** Ruff errors · **0** `code-audit` findings · **Linux Foundation OpenSSF Best Practices Passing Badge (`#19088`)**
