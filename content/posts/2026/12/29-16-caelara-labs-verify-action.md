---
title: Verify OEN Receipt
date: 2026-12-29 16:59:36 +00:00
tags:
  - caelara-labs
  - GitHub Actions
draft: false
repo: https://github.com/caelara-labs/verify-action
marketplace: https://github.com/marketplace/actions/verify-oen-receipt
version: v1.0.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action verifies an Ed25519 receipt from Open Edge Network (OEN) within your workflow by checking the signature against a published key and verifying the expiry time. It prevents any changes to the receipt and is free of account or dependency requirements. The action reads the public keys, checks the signature locally, and fails the step when anything is changed.
---


Version updated for **https://github.com/caelara-labs/verify-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/verify-oen-receipt) to find the latest changes.

## Action Summary

This GitHub Action verifies an Ed25519 receipt from Open Edge Network (OEN) within your workflow by checking the signature against a published key and verifying the expiry time. It prevents any changes to the receipt and is free of account or dependency requirements. The action reads the public keys, checks the signature locally, and fails the step when anything is changed.

## What's Changed

Initial GitHub Marketplace release of `caelara-labs/verify-action`.

### What It Verifies
- **Cryptographic Attestation:** Verifies `Ed25519` signed execution receipts (`oen-receipt/1` and `shield-receipt/2`) directly inside CI/CD workflows.
- **JWKS-Backed:** Validates signatures against the public key set at your own `jwks-url` or `https://edge.caelaralabs.com/.well-known/jwks.json` without sending private payloads.
- **Deterministic CI Gate:** Outputs `verified` and `signer-kid` so pipelines fail closed on tampered or expired receipts.

