---
title: DoraFolio EBA DORA RoI Validator
date: 2026-12-30 10:22:14 +00:00
tags:
  - zybric
  - GitHub Actions
draft: false
repo: https://github.com/zybric/dorafolio-roi-action
marketplace: https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator
version: v1.2.4
dependentsNumber: "?"
actionType: Node
nodeVersion: 20
actionSummary: |
  The GitHub Action automates the deterministic validation of EU DORA Register of Information `.zip` archives and extracted report packages using EBA DPM 4.0 xBRL-CSV standards. It performs over 100 checks, including EBA rules, CSSF guidelines, and BaFin/MVP Type 705 cross-table LEI drift validation. The action runs without runtime dependencies and zero telemetry by default. It emits actionable CI output with annotations, a Markdown summary table, structured outputs, and optional JSON/SARIF exports for GitHub Code Scanning.
---


Version updated for **https://github.com/zybric/dorafolio-roi-action** to version **v1.2.4**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **20**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dorafolio-eba-dora-roi-validator) to find the latest changes.

## Action Summary

The GitHub Action automates the deterministic validation of EU DORA Register of Information `.zip` archives and extracted report packages using EBA DPM 4.0 xBRL-CSV standards. It performs over 100 checks, including EBA rules, CSSF guidelines, and BaFin/MVP Type 705 cross-table LEI drift validation. The action runs without runtime dependencies and zero telemetry by default. It emits actionable CI output with annotations, a Markdown summary table, structured outputs, and optional JSON/SARIF exports for GitHub Code Scanning.

## What's Changed

## What's Changed in v1.2.4

### Attachment Security, Diagnostic Sanitization & ZIP Container Hardening (101 Deterministic Offline Rules)

- **Direct `attachments/*.xlsx` & Disguised-ZIP Inspection (`EBA-V510-ATTACHMENTS`):** Inspects direct `attachments/*.xlsx` files through bounded OOXML ZIP validation (enforcing `[Content_Types].xml` and `xl/workbook.xml`, rejecting symlinks/special files, path traversal, encryption, nested ZIPs/XLSX, and decompression bombs), and blocks `.pdf`/`.csv` attachments whose payload begins with ZIP magic signatures (`PK\x03\x04`, `PK\x05\x06`, `PK\x07\x08`).
- **True ISO-8859-1 Non-UTF-8 ZIP Entry Decoding:** Decodes non-UTF-8 (bit 11 = 0) ZIP entry names via exact 1:1 ISO-8859-1 byte-to-codepoint mapping instead of `windows-1252`, ensuring C1 control bytes (`0x80`–`0x9F`, including CSI `0x9B` and ST `0x9C`) and soft-hyphen (`0xAD`) are rejected consistently on both outer packages and nested attachments.
- **Hardened 7/8-Bit Escape Stripping & Pre-Interpolated Diagnostics:** Strips all 7-bit and 8-bit CSI, OSC, DCS, SOS, PM, and APC control strings with proper `\u009C` (8-bit ST), `\u001B\\` (7-bit ST), BEL (`\u0007`), next-ESC, and line-break termination without swallowing subsequent diagnostic prose, and pre-sanitizes user-supplied tokens before diagnostic interpolation across JSON, SARIF, Step Summary, and GitHub Actions annotations.
- **Valid Single-Disk ZIP64 & Strict ZIP Structural Checks:** Adds valid single-disk ZIP64 outer archive support with dual-CD polyglot defense, rejects Unicode line/paragraph separators (`U+2028`/`U+2029`) in ZIP entry names, enforces fatal UTF-8 decoding when GP bit 11 is set, rejects LFH/CD bit-11 mismatches, and rejects leading SFX prefixes, overlapping ranges, and unaccounted inter-entry gap bytes while accepting compliant bit-3 Data Descriptors.
- **Bounded GLEIF Streaming:** Skips zero-byte chunks while enforcing the strict 256 KiB streaming response cap when opt-in `check-gleif: "true"` is enabled (default remains `"false"` / zero network calls).

### Privacy, Runtime & Licensing

- **Zero runtime dependencies** — runs directly on Node 20+ built-ins (`dist/index.mjs`).
- **100% offline & zero telemetry by default** — zero outbound network requests unless opt-in `check-gleif: "true"` is explicitly configured (default: `"false"`).
- MIT-licensed by **Zybric** (`support@zybric.com`).

### Usage

```yaml
- uses: zybric/dorafolio-roi-action@v1
  with:
    path: "./dora-roi-2027.zip"
    fail-on-error: "true"
```

(`@v1` now points to `v1.2.4`; immutable tags `v1.2.3`, `v1.2.2`, `v1.2.1`, `v1.2.0`, `v1.1.0`, and `v1.0.0` remain unchanged.)

### Links

- **Free Browser-Local Validator (0 bytes uploaded):** https://dorafolio.zybric.com/validator
- **1-Click Auto-Repair, Board PDF Certificates & GLEIF Monitoring:** https://dorafolio.zybric.com/pricing
