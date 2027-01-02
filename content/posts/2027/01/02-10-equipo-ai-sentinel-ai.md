---
title: "Sentinel-IA Debt & Secret Radar"
date: 2027-01-02 10:33:05 +00:00
tags:
  - "equipo-ai"
  - GitHub Actions
draft: false
repo: "https://github.com/equipo-ai/sentinel-ai"
marketplace: "https://github.com/marketplace/actions/sentinel-ia-debt-secret-radar"
version: "v1.2.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Sentinel-IA is an AI-driven security and coding workbench designed to automate tasks, solve problems, and improve efficiency within the context of offensive security. It separates AI reasoning from execution authority, ensuring local privacy by not sending sensitive information to third-party servers. The action provides a fail-closed Rust policy engine for auditing commands before they execute, OS/kernel sandboxing through macOS Seatbelt and Docker Kali/eBPF CO-RE, and built-in debt-radar functionality for offline tech-debt scanning. It also includes features like local audit trails, vector memory, and offline licensing options for tailored use cases and compliance requirements."
---


Version updated for **https://github.com/equipo-ai/sentinel-ai** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sentinel-ia-debt-secret-radar) to find the latest changes.

## Action Summary

Sentinel-IA is an AI-driven security and coding workbench designed to automate tasks, solve problems, and improve efficiency within the context of offensive security. It separates AI reasoning from execution authority, ensuring local privacy by not sending sensitive information to third-party servers. The action provides a fail-closed Rust policy engine for auditing commands before they execute, OS/kernel sandboxing through macOS Seatbelt and Docker Kali/eBPF CO-RE, and built-in debt-radar functionality for offline tech-debt scanning. It also includes features like local audit trails, vector memory, and offline licensing options for tailored use cases and compliance requirements.

## What's Changed

## What's New in v1.2.0

- **Official GitHub Action (`action.yml`, ready for GitHub Marketplace):**
  - Composite action using pure-Go static binaries (`linux/amd64` and `linux/arm64`, zero CGo, zero external dependencies).
  - Strict script-injection hygiene (all inputs passed via `env:`) and fail-closed **SHA256 verification** before execution.
  - Outputs: `score`, `critical`, `high`, `medium`, `low`, `total`, `sarif-file`.
  - Native **GitHub Job Summary** Markdown table + **SARIF 2.1.0** report compatible with `github/codeql-action/upload-sarif@v3`.
- **Standalone `sentinel-debt-radar` CLI (`cmd/debt-radar`):**
  - Flags: `--path`, `--json`, `--sarif`, `--summary-file`, `--github-output`, `--fail-on-critical`, `--fail-on-high`, `--min-score`.
- **Marketplace & MCP Directory Listing Guide:** [`docs/MARKETPLACE_LISTINGS.md`](https://github.com/equipo-ai/sentinel-ai/blob/v1.2.0/docs/MARKETPLACE_LISTINGS.md).

All Go unit tests pass with `-race`, zero external dependencies added to `go.mod`, and `cmd/debt-radar` self-scans at **100/100**.
