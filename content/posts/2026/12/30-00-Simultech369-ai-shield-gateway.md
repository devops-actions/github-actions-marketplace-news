---
title: AI Shield Security & Solidity Audit
date: 2026-12-30 00:12:50 +00:00
tags:
  - Simultech369
  - GitHub Actions
draft: false
repo: https://github.com/Simultech369/ai-shield-gateway
marketplace: https://github.com/marketplace/actions/ai-shield-security-solidity-audit
version: v1.4.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 20
actionSummary: |
  This GitHub Action provides a comprehensive suite of AI Shield Gateway functionalities including PII masking, secret surrogate masking, EVM deposit verification, and contract linter. It ensures zero-leak protection by masking personal information and verifying deposits accurately, while also providing tools to inspect verified JSON responses and validate citations through RAG grounding.
---


Version updated for **https://github.com/Simultech369/ai-shield-gateway** to version **v1.4.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-shield-security-solidity-audit) to find the latest changes.

## Action Summary

This GitHub Action provides a comprehensive suite of AI Shield Gateway functionalities including PII masking, secret surrogate masking, EVM deposit verification, and contract linter. It ensures zero-leak protection by masking personal information and verifying deposits accurately, while also providing tools to inspect verified JSON responses and validate citations through RAG grounding.

## What's Changed

Highlights
Zero-Dependency Reusable GitHub Action (action.yml) — Run deterministic Solidity deposit-bug scanning, CouncilEngine CWE auditing, and secret-leak detection (including >4096-char minified lines & PEM keys) natively on node20 with zero npm install, signed SHA-256 receipts, Step Summary tables, and optional sticky PR comments:
yaml
- uses: Simultech369/ai-shield-gateway@v1.4.0
  with:
    fail-on: critical
    scan-solidity: true
    scan-cwe: true
    scan-secrets: true
    post-pr-comment: true
    
Hosted tx_hash-Only Live Base & Ethereum Deposit Verification (POST /v1/verify-deposit) — Pass { chain_id: "8453", tx_hash: "0x...", expected_recipient: "0x..." } without running an RPC node; fetches live receipt + authoritative chain head from operator-allowlisted RPCs and verifies canonical USDC (6-dec) / cbBTC (8-dec) deposits fail-closed.
8-Tool MCP Server (@simultech369/ai-shield-mcp@0.2.0) — Adds hosted shield_extract_url (pinned-DNS SSRF-hardened Web-to-Markdown extraction) and remote tx_hash support alongside 7 offline $0 deterministic tools (npx -y @simultech369/ai-shield-mcp).
Security Hardening — Fixed Node 20+ autoSelectFamily { all: true } pinned-DNS lookup in /v1/extract, replaced Cheerio DOM mutations with a read-only Markdown serializer, added Express 4 async paywall try/catch, and enforced per-provider upstream key isolation.
