---
title: "Presencis EU CRA & PQC CBOM Gate"
date: 2027-01-01 23:41:42 +00:00
tags:
  - "Presencis-com"
  - GitHub Actions
draft: false
repo: "https://github.com/Presencis-com/eu-cra-sbom-action"
marketplace: "https://github.com/marketplace/actions/presencis-eu-cra-pqc-cbom-gate"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks a software bill of materials against the EU Cyber Resilience Act baseline rubric and cryptographic bill of materials for post-quantum readiness, verifying returned receipts offline with Ed25519 and ML-DSA-65. It automates compliance verification tasks using SBOMs (Software Bill of Materials) and CBOMs (Cryptographic Bill of Materials)."
---


Version updated for **https://github.com/Presencis-com/eu-cra-sbom-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/presencis-eu-cra-pqc-cbom-gate) to find the latest changes.

## Action Summary

This GitHub Action checks a software bill of materials against the EU Cyber Resilience Act baseline rubric and cryptographic bill of materials for post-quantum readiness, verifying returned receipts offline with Ed25519 and ML-DSA-65. It automates compliance verification tasks using SBOMs (Software Bill of Materials) and CBOMs (Cryptographic Bill of Materials).

## What's Changed

## v1.0.0 — Initial Release

- Zero npm runtime dependencies (Node.js 20+ native ESM)
- Bundled offline `128 KB` WebAssembly `Ed25519 + ML-DSA-65` receipt verifier with pinned SHA-256 integrity and JWKS snapshot
- Works immediately with zero configuration against the public keyless sandbox (`production_audit_eligible: false`) or with a licensed `PRESENCIS_API_KEY`

### Pinned Workflow Usage

```yaml
- uses: Presencis-com/eu-cra-sbom-action@a0aa0e2e68719cf90f1eee07403979fa4dc6f931 # v1.0.0
```

**Full Changelog**: https://github.com/Presencis-com/eu-cra-sbom-action/commits/v1.0.0

**Full Changelog**: https://github.com/Presencis-com/eu-cra-sbom-action/commits/v1.0.0
