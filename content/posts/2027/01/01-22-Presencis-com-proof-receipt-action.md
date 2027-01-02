---
title: "Presencis Proof Receipt & Provenance"
date: 2027-01-01 22:34:34 +00:00
tags:
  - "Presencis-com"
  - GitHub Actions
draft: false
repo: "https://github.com/Presencis-com/proof-receipt-action"
marketplace: "https://github.com/marketplace/actions/presencis-proof-receipt-provenance"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The action hashes release files locally, submits a CycloneDX bill of materials (BOM), and saves the dual-signed receipt with the hashes. It also appends a provenance event using a chain ID and an API key for BOM verification and inventory metadata submission. The output includes the subject digest, receipt SHA-256 hash, bundle path, verification status, production audit eligibility, and chain sequence number."
---


Version updated for **https://github.com/Presencis-com/proof-receipt-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/presencis-proof-receipt-provenance) to find the latest changes.

## Action Summary

The action hashes release files locally, submits a CycloneDX bill of materials (BOM), and saves the dual-signed receipt with the hashes. It also appends a provenance event using a chain ID and an API key for BOM verification and inventory metadata submission. The output includes the subject digest, receipt SHA-256 hash, bundle path, verification status, production audit eligibility, and chain sequence number.

## What's Changed

## v1.0.0 — Initial Release

- Zero npm runtime dependencies (Node.js 20+ native ESM)
- Bundled offline `128 KB` WebAssembly `Ed25519 + ML-DSA-65` receipt verifier with pinned SHA-256 integrity and JWKS snapshot
- Works immediately with zero configuration against the public keyless sandbox (`production_audit_eligible: false`) or with a licensed `PRESENCIS_API_KEY`

### Pinned Workflow Usage

```yaml
- uses: Presencis-com/proof-receipt-action@106f7aa809305b77ff6f1955ecdaaa78454020c8 # v1.0.0
```

**Full Changelog**: https://github.com/Presencis-com/proof-receipt-action/commits/v1.0.0

**Full Changelog**: https://github.com/Presencis-com/proof-receipt-action/commits/v1.0.0
