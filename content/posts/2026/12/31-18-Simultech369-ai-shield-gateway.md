---
title: AI Shield Security & Solidity Audit
date: 2026-12-31 18:35:17 +00:00
tags:
  - Simultech369
  - GitHub Actions
draft: false
repo: https://github.com/Simultech369/ai-shield-gateway
marketplace: https://github.com/marketplace/actions/ai-shield-security-solidity-audit
version: v1.5.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `ai-shield-gateway` provides a comprehensive suite of privacy and security services, including PII masking, EVM deposit verification, and Solidity linter. It offers zero-leak protection by encrypting and verifying data at rest, auditing transactions, and enforcing strict rules on contract behavior. The action supports various endpoints for different types of data protection tasks.
---


Version updated for **https://github.com/Simultech369/ai-shield-gateway** to version **v1.5.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ai-shield-security-solidity-audit) to find the latest changes.

## Action Summary

The GitHub Action `ai-shield-gateway` provides a comprehensive suite of privacy and security services, including PII masking, EVM deposit verification, and Solidity linter. It offers zero-leak protection by encrypting and verifying data at rest, auditing transactions, and enforcing strict rules on contract behavior. The action supports various endpoints for different types of data protection tasks.

## What's Changed

## Highlights

- **OASIS SARIF 2.1.0 Code Scanning Export (`sarif-file`):** Pipe deterministic Solidity, CouncilEngine CWE, and secret-leak findings straight into GitHub's **Security → Code scanning** tab via `github/codeql-action/upload-sarif@v4` with deduplicated rules, CVSS `security-severity`, 3-digit CWE tags, collision-free `partialFingerprints`, `inSource` suppression records, and `properties.receiptSha256`.
  ```yaml
  - uses: Simultech369/ai-shield-gateway@v1.5.0
    with:
      fail-on: critical
      sarif-file: ai-shield-results.sarif
      post-pr-comment: true
  - uses: github/codeql-action/upload-sarif@v4
    if: (success() || failure()) && hashFiles('ai-shield-results.sarif') != ''
    with:
      sarif_file: ai-shield-results.sarif
      category: ai-shield-security-audit
  ```
- **Node 24 Action Runtime (`using: "node24"`):** Upgraded from deprecated `node20` to `node24` for zero deprecation warnings on GitHub-hosted runners, with zero `npm install` overhead and a ready-to-copy starter workflow at [`examples/github-code-scanning.yml`](https://github.com/Simultech369/ai-shield-gateway/blob/v1.5.0/examples/github-code-scanning.yml).
- **Auditable Inline Suppressions & `.env` Scanning:** Supports language-specific, rule-scoped `// ai-shield-ignore RULE_ID: reason` (`#` for Python) recorded into signed SHA-256 receipts and SARIF `suppressions[]` (wildcards, `SECRET_LEAK_DETECTED`, and `CWE-798` are strictly un-suppressible; multiline comments/templates/docstrings and `\u2028`/`\u2029` cannot spoof suppressions). Added literal `.env` / `.env.*` dotfile scanning and symlink/dangling-symlink containment (`O_NOFOLLOW`) on `sarif-file`.
- **Universal Cryptographic Receipt Verifier (All 10 `dizzy.*.v1` Schemas):**
  - **Free public HTTP endpoint:** `POST /v1/verify-receipt` (zero paywall, resilient to `jsonb` / `jq -S` key reordering, blocks `__proto__` smuggling and bound-array shadowing)
  - **Interactive CSP-locked browser UI:** [https://ai-shield-gateway-7zlt.onrender.com/verify](https://ai-shield-gateway-7zlt.onrender.com/verify)
  - **9-tool MCP Server + offline CLI (`@simultech369/ai-shield-mcp@0.2.1`):** Adds `shield_verify_receipt` (`$0` offline) and `npx -y @simultech369/ai-shield-mcp verify receipt.json` (or `verify -` via stdin).

