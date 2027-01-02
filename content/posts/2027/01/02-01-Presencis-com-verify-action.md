---
title: "Presencis Verify"
date: 2027-01-02 01:41:11 +00:00
tags:
  - "Presencis-com"
  - GitHub Actions
draft: false
repo: "https://github.com/Presencis-com/verify-action"
marketplace: "https://github.com/marketplace/actions/presencis-verify"
version: "v1.0.1"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "This GitHub Action checks a bill of materials (BOM), receipt, or signed TFPAK001 pack using local files on the runner. It verifies these documents with Node.js 22 or newer and the bundled verifier. The action supports verification for JSON input files and packs with pins and requires human-declared custody. It can handle various modes such as auto-detection based on file suffixes, BOM verification, and pack verification."
---


Version updated for **https://github.com/Presencis-com/verify-action** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/presencis-verify) to find the latest changes.

## Action Summary

This GitHub Action checks a bill of materials (BOM), receipt, or signed TFPAK001 pack using local files on the runner. It verifies these documents with Node.js 22 or newer and the bundled verifier. The action supports verification for JSON input files and packs with pins and requires human-declared custody. It can handle various modes such as auto-detection based on file suffixes, BOM verification, and pack verification.

## What's Changed

Offline deterministic verification for CycloneDX/SPDX BOMs, AI-BOM/CBOM/VSBOM manifests, Ed25519 + ML-DSA-65 receipts, and signed TFPAK001 packs.

- Zero runtime dependencies and zero outbound network calls during verification.
- Verifies canonical RFC 8785 digests and Ed25519 + ML-DSA-65 signatures locally.
- Recommended usage: pin by full 40-character commit SHA `Presencis-com/verify-action@5ed43f8ad4f579d9f3be5c23b7c87cf5dc38f1fc`.

**Full Changelog**: https://github.com/Presencis-com/verify-action/compare/v1.0.0...v1.0.1

**Full Changelog**: https://github.com/Presencis-com/verify-action/compare/v1.0.0...v1.0.1
