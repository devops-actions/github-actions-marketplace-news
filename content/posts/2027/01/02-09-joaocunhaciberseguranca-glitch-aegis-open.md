---
title: "aegis-open Security Audit"
date: 2027-01-02 09:34:41 +00:00
tags:
  - "joaocunhaciberseguranca-glitch"
  - GitHub Actions
draft: false
repo: "https://github.com/joaocunhaciberseguranca-glitch/aegis-open"
marketplace: "https://github.com/marketplace/actions/aegis-open-security-audit"
version: "v1.2.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "The `aegis-open` GitHub Action is a lightweight, offline-first cyber defense platform that automates security audits and hardening tasks on Windows, Linux, or macOS machines. It provides comprehensive security assessments including Secure-by-Default Audits (using Lynis), RBVM (Risk-Based Vulnerability Management), Cryptographic File Integrity Monitoring, Read-Only Persistence & Live Memory Hunting, White-Box Config/IaC Auditing, Behavioral NDR, and a Unified GRC Executive Dossier. The action is designed to be zero-dependency and run in under 256 MB of RAM, supporting various operating systems and offering advanced security features without external dependencies or network requirements."
---


Version updated for **https://github.com/joaocunhaciberseguranca-glitch/aegis-open** to version **v1.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/aegis-open-security-audit) to find the latest changes.

## Action Summary

The `aegis-open` GitHub Action is a lightweight, offline-first cyber defense platform that automates security audits and hardening tasks on Windows, Linux, or macOS machines. It provides comprehensive security assessments including Secure-by-Default Audits (using Lynis), RBVM (Risk-Based Vulnerability Management), Cryptographic File Integrity Monitoring, Read-Only Persistence & Live Memory Hunting, White-Box Config/IaC Auditing, Behavioral NDR, and a Unified GRC Executive Dossier. The action is designed to be zero-dependency and run in under 256 MB of RAM, supporting various operating systems and offering advanced security features without external dependencies or network requirements.

## What's Changed

## What's New in aegis-open v1.2.0

A major leap toward **enterprise-scale multi-OS visibility**, **sub-minute dwell-time reduction**, **personal/SMB zero-friction anti-ransomware protection**, and **deterministic AI/MCP supervision** — still **100% Python 3.9+ stdlib, zero external dependencies, zero core network egress** (`66/66` tests, `0` Bandit issues, `0` CodeQL alerts):

- **Anti-Ransomware FIM 2.0 & Continuous Watch (`aegis-open fim watch --notify --alert-log`):**
  - **Magic-Byte Header Integrity (`RANSOMWARE_HEADER_CORRUPTED`, `CRITICAL | T1486`):** catches full, intermittent, header-only, and Base64 low-entropy encryption on already-compressed documents (`.pdf`, `.docx`, `.xlsx`, `.pptx`, `.zip`, `.jpg`, `.png`, `.sqlite`) with zero false positives on normal edits.
  - **Dual Shannon Entropy (Global + First-4KB Header)** + **Mass-Rename/Ransom-Note Burst Correlation (`RANSOMWARE_BURST`)**.
  - **Offline Native OS Notifications (`--notify`)** for Windows, macOS, and Linux Desktop end users + deduplicated **SIEM NDJSON (`--alert-log`)** + one-click background installers in `deploy/`.
- **Continuous Dwell-Time Sentinel (`aegis-open sentinel`):** multi-pillar delta monitoring (`triage` + `hunt` + `fim` + `ai-guard`) with SQLite deduplication (zero alert fatigue) and **`--auto-bundle`** automatic ISO/IEC 27037 forensic evidence sealing on NEW CRITICAL signals.
- **Deterministic AI & MCP Supervisor (`aegis-open ai-guard`):** zero-hallucination guardrail for insecure MCP configs (`0.0.0.0`, remote HTTP, unrestricted shell, plaintext keys), exposed local LLM services (Ollama `:11434`, LM Studio `:1234`, Gradio `:7860`), exposed AI API keys, hidden Unicode/Bidi Prompt Injection, and AI agent tool-call logs (`--agent-log`).
- **IAB & LOLBins Triage (`aegis-open triage`):** detects suspicious `~/.ssh/authorized_keys` / weak private keys (`T1098.004`), excessive `sudo`/`wheel` members (`T1136`), and obfuscated Living-off-the-Land commands (`T1218`).
- **Enterprise Multi-Host Fleet Dossier & Cloud/IaC (`fleet-report`, `report --triage-json`, `code-audit`):** consolidates Windows + Linux + macOS hosts into one offline Fleet Executive HTML Dossier; adds Enterprise Linux (`SELinux`, `firewalld`, `rpm`/`apk`, `dnf-automatic`) and 5 Kubernetes & Terraform IaC rules (now **30 rules**).
- **Real 3-OS Lab Calibrations:** fixed unprivileged macOS `MAC-SSH-01`, VMware Tools `PERS-MAC-LAUNCH`, router ephemeral ports in `NDR-SCAN-01`, `NDR-CORR-01` chronological window, and GRC `A.8.9` threshold.
