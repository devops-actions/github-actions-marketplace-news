---
title: EU AI Act, AI-BOM & LLM-SDK Security Gate
date: 2026-12-30 02:16:43 +00:00
tags:
  - datadock-labs
  - GitHub Actions
draft: false
repo: https://github.com/datadock-labs/eu-ai-act-aibom-gate
marketplace: https://github.com/marketplace/actions/eu-ai-act-ai-bom-llm-sdk-security-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action audits EU AI Act compliance and LLM security across various AI SDKs, generating a CycloneDX 1.6 AI-BOM, SARIF report, CSV, and SHA-256 JSON artifact. It ensures zero runtime dependencies, telemetry, and API keys, with 14 deterministic rules covering governance, prompt injection, PII/PHI egress, model pinning, agentic privileges, and provenance.
---


Version updated for **https://github.com/datadock-labs/eu-ai-act-aibom-gate** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/eu-ai-act-ai-bom-llm-sdk-security-gate) to find the latest changes.

## Action Summary

This GitHub Action audits EU AI Act compliance and LLM security across various AI SDKs, generating a CycloneDX 1.6 AI-BOM, SARIF report, CSV, and SHA-256 JSON artifact. It ensures zero runtime dependencies, telemetry, and API keys, with 14 deterministic rules covering governance, prompt injection, PII/PHI egress, model pinning, agentic privileges, and provenance.

## What's Changed

Offline EU AI Act (Art. 50/53/Annex III), CycloneDX AI-BOM & LLM-SDK security gate. Zero deps, zero egress, SARIF 2.1.0.

- Zero dependencies, zero external egress, Node 24 runtime (`using: node24`)
- SARIF 2.1.0, RFC 4180 CSV, SHA-256 JSON, and GitHub Step Summary outputs
- Privacy Policy: https://datadock-labs.github.io/privacy/github-eu-ai-act-aibom-gate.html
- Support: https://datadock-labs.github.io/support.html
