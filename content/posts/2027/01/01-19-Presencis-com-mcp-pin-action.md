---
title: Presencis MCP Pin & Prompt Gate
date: 2027-01-01 19:03:28 +00:00
tags:
  - Presencis-com
  - GitHub Actions
draft: false
repo: https://github.com/Presencis-com/mcp-pin-action
marketplace: https://github.com/marketplace/actions/presencis-mcp-pin-prompt-gate
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks model context protocol tool descriptions and input schemas against an approved baseline, scans workspace text for covert Unicode, and replay recorded decisions against proposed policy rules. It provides a local Unicode scan and supports running candidate tests against baseline manifests to verify compatibility. The action outputs verdicts and receipts based on the configured rules and settings.
---


Version updated for **https://github.com/Presencis-com/mcp-pin-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/presencis-mcp-pin-prompt-gate) to find the latest changes.

## Action Summary

This GitHub Action checks model context protocol tool descriptions and input schemas against an approved baseline, scans workspace text for covert Unicode, and replay recorded decisions against proposed policy rules. It provides a local Unicode scan and supports running candidate tests against baseline manifests to verify compatibility. The action outputs verdicts and receipts based on the configured rules and settings.

## What's Changed

## v1.0.0 — Initial Release

- Zero npm runtime dependencies (Node.js 20+ native ESM)
- Bundled offline `128 KB` WebAssembly `Ed25519 + ML-DSA-65` receipt verifier with pinned SHA-256 integrity and JWKS snapshot
- Works immediately with zero configuration against the public keyless sandbox (`production_audit_eligible: false`) or with a licensed `PRESENCIS_API_KEY`

### Pinned Workflow Usage

```yaml
- uses: Presencis-com/mcp-pin-action@87f5c2c9127cb15ab8a5caefb53d6a9dfa760bbb # v1.0.0
```

**Full Changelog**: https://github.com/Presencis-com/mcp-pin-action/commits/v1.0.0

**Full Changelog**: https://github.com/Presencis-com/mcp-pin-action/commits/v1.0.0
