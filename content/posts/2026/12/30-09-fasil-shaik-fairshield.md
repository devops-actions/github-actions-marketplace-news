---
title: FairShield Security Scan
date: 2026-12-30 09:12:45 +00:00
tags:
  - fasil-shaik
  - GitHub Actions
draft: false
repo: https://github.com/fasil-shaik/fairshield
marketplace: https://github.com/marketplace/actions/fairshield-security-scan
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  FairShield is a comprehensive security and governance tool that provides two integrated layers of defense: a tech-agnostic security scanner and org reporter, and an agent-based fair-usage and anti-exploitation gateway. It automates the detection of security vulnerabilities, leakage of secrets, and other threats across various programming languages, outputting SARIF reports for analysis. The gateway authenticates agents using secure Bearer tokens, enforces rate limits, blocks dangerous commands, and maintains a tamper-evident audit log that is chainable. FairShield ensures robust security and governance by enforcing strict configuration validation and user approvals for certain actions.
---


Version updated for **https://github.com/fasil-shaik/fairshield** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/fairshield-security-scan) to find the latest changes.

## Action Summary

FairShield is a comprehensive security and governance tool that provides two integrated layers of defense: a tech-agnostic security scanner and org reporter, and an agent-based fair-usage and anti-exploitation gateway. It automates the detection of security vulnerabilities, leakage of secrets, and other threats across various programming languages, outputting SARIF reports for analysis. The gateway authenticates agents using secure Bearer tokens, enforces rate limits, blocks dangerous commands, and maintains a tamper-evident audit log that is chainable. FairShield ensures robust security and governance by enforcing strict configuration validation and user approvals for certain actions.

## What's Changed

## FairShield v0.1.0

Initial public release of **FairShield** — an open-source, zero-runtime-dependency TypeScript security scanner, org reporter, and AI agent fair-usage & anti-exploitation gateway.

### Highlights
- **Tech-Agnostic Security Scanner (`fairshield scan`):** Built-in offline rule packs for secrets (`FS-SEC-*`), injection patterns (`FS-INJ-*`), Dockerfile/CI/manifest hygiene (`FS-INF-*`), and AI/MCP configs (`FS-MCP-*`), plus inline `fairshield-ignore` suppressions and `--baseline` filtering.
- **Org-Grade Reporting (`fairshield report`):** Emits **SARIF 2.1.0** (for GitHub Code Scanning), **JSON**, **Console**, and self-contained **HTML** reports.
- **Optional Integrations:** Live OSV dependency advisory lookups (`--osv`), external scanner adapters (`--adapters semgrep,trivy,gitleaks`), and opt-in AI finding triage (`--ai` via local Ollama or OpenAI-compatible endpoints with automatic secret redaction).
- **Agent Fair-Usage & Anti-Exploit Gateway (`fairshield guard`, `fairshield mcp-stdio`):** Per-agent Bearer auth, path traversal / dangerous shell / DNS-aware SSRF blocking, secret & prompt-injection redaction, fair-usage quotas, tamper-evident SHA-256/HMAC hash-chained audit logs (`audit.jsonl`), and a live `/dashboard`.
- **GitHub Action (`action.yml`):** Composite action that scans your repository, generates SARIF 2.1.0 + HTML reports, and uploads SARIF to GitHub Code Scanning.
- **Manifest V3 Chrome Extension (`extension/`):** Offline client-side page scanner + interactive Gateway Guard popup.

### GitHub Action Usage
```yaml
- uses: fasil-shaik/fairshield@v0.1.0
  with:
    path: '.'
    osv: 'false'
    upload-sarif: 'true'
```

### Verification
- **82 / 82** unit & integration tests passing across **15** test files (Linux CI + Windows)
- Strict TypeScript (`tsc --noEmit`) and self-scan passing with 0 critical/high findings
