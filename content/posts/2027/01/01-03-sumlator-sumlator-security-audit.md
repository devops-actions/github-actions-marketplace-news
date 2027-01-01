---
title: Sumlator Domain Security Audit
date: 2027-01-01 03:14:45 +00:00
tags:
  - sumlator
  - GitHub Actions
draft: false
repo: https://github.com/sumlator/sumlator-security-audit
marketplace: https://github.com/marketplace/actions/sumlator-domain-security-audit
version: v2.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  **Sumlator Domain Security Audit GitHub Action (v2.0)** automates the audit of production domains for HTTP security headers, SSL/TLS certificate hygiene, SPF / DMARC / DNSSEC / CAA, and passive CVE advisories. It uploads SARIF 2.1.0 findings to GitHub Security → Code Scanning and writes a full Markdown report to `$GITHUB_STEP_SUMMARY`, providing detailed grade information and failure gates for each domain audited.
---


Version updated for **https://github.com/sumlator/sumlator-security-audit** to version **v2.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sumlator-domain-security-audit) to find the latest changes.

## Action Summary

**Sumlator Domain Security Audit GitHub Action (v2.0)** automates the audit of production domains for HTTP security headers, SSL/TLS certificate hygiene, SPF / DMARC / DNSSEC / CAA, and passive CVE advisories. It uploads SARIF 2.1.0 findings to GitHub Security → Code Scanning and writes a full Markdown report to `$GITHUB_STEP_SUMMARY`, providing detailed grade information and failure gates for each domain audited.

## What's Changed

### Highlights (`v2.0.0`)
- **SARIF 2.1.0 Export (`sarif-file`):** Upload HTTP header, TLS, SPF/DMARC, DNSSEC, and passive CVE findings directly to GitHub Code Scanning via `github/codeql-action/upload-sarif@v3`.
- **Multi-Domain & CVE Gate:** Audit multiple domains via `domains`, fail on `fail-on-grade`, `fail-on-cve` (high-confidence / CISA KEV), and optional `require-dnssec`.
- **GitHub Marketplace Compliant:** `action.yml` description strictly 109 chars (`<=125`), `branding: shield/blue`, zero npm install overhead.
- **Floating `v2` Tag:** Pin `uses: tqpqpqp/sumlator-security-audit@v2` (`v1` stays pinned to `v1.1.1` for backward compatibility).

GitHub Marketplace: https://github.com/marketplace/actions/sumlator-domain-security-audit | Portal: https://tqpqpqp.github.io/sumlator-security-audit/
