---
title: "Presencis Model Gate"
date: 2027-01-01 22:33:42 +00:00
tags:
  - "Presencis-com"
  - GitHub Actions
draft: false
repo: "https://github.com/Presencis-com/model-gate-action"
marketplace: "https://github.com/marketplace/actions/presencis-model-gate"
version: "v1.0.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "The GitHub Action, `presencis/model-gate-action`, automates the gatekeeping process for SafeTensors, GGUF files, and tokenizers by sending them to a Presencis API for admission. This action verifies their Ed25519 and ML-DSA-65 signatures with an offline verifier. The tool helps ensure that models are safe to load by checking their contents against prescribed standards and metadata. It outputs the admission verdicts, verified status, and receipts, which can be useful for debugging and auditing model loading processes."
---


Version updated for **https://github.com/Presencis-com/model-gate-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/presencis-model-gate) to find the latest changes.

## Action Summary

The GitHub Action, `presencis/model-gate-action`, automates the gatekeeping process for SafeTensors, GGUF files, and tokenizers by sending them to a Presencis API for admission. This action verifies their Ed25519 and ML-DSA-65 signatures with an offline verifier. The tool helps ensure that models are safe to load by checking their contents against prescribed standards and metadata. It outputs the admission verdicts, verified status, and receipts, which can be useful for debugging and auditing model loading processes.

## What's Changed

## v1.0.0 — Initial Release

- Zero npm runtime dependencies (Node.js 20+ native ESM)
- Bundled offline `128 KB` WebAssembly `Ed25519 + ML-DSA-65` receipt verifier with pinned SHA-256 integrity and JWKS snapshot
- Works immediately with zero configuration against the public keyless sandbox (`production_audit_eligible: false`) or with a licensed `PRESENCIS_API_KEY`

### Pinned Workflow Usage

```yaml
- uses: Presencis-com/model-gate-action@8b35b7e516b2d919d5319bae7669e80e2f2fd987 # v1.0.0
```

**Full Changelog**: https://github.com/Presencis-com/model-gate-action/commits/v1.0.0

**Full Changelog**: https://github.com/Presencis-com/model-gate-action/commits/v1.0.0
