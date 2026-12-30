---
title: qshift PQC scan
date: 2026-12-30 11:18:48 +00:00
tags:
  - qshiftlabs
  - GitHub Actions
draft: false
repo: https://github.com/qshiftlabs/qshift
marketplace: https://github.com/marketplace/actions/qshift-pqc-scan
version: v0.2.69
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  `qshift` is a post-quantum readiness scanner by QShift Labs that identifies quantum-vulnerable and weak cryptography in code. It offers a one-file HTML report with a grade, next steps, and every finding, as well as the ability to rewrite weak TLS lines in nginx, Apache, and HAProxy configs.
---


Version updated for **https://github.com/qshiftlabs/qshift** to version **v0.2.69**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/qshift-pqc-scan) to find the latest changes.

## Action Summary

`qshift` is a post-quantum readiness scanner by QShift Labs that identifies quantum-vulnerable and weak cryptography in code. It offers a one-file HTML report with a grade, next steps, and every finding, as well as the ability to rewrite weak TLS lines in nginx, Apache, and HAProxy configs.

## What's Changed

## What is new

- **Windows**: Microsoft Defender took the 0.2.68 program for Windows (amd64), also inside `qshift_mcp.mcpb`, for "Trojan:Win32/Wacatac.B!ml". It was a false alarm: building the public source again gives the same file, byte for byte. The Windows programs now keep their debug symbols, and Defender finds nothing in them. Nothing else changed in how they are built.
- `qshift scan` no longer writes a report or a baseline through a link that sits in the scanned folder. Someone else's code could have pointed a report at another file of yours. Links outside the scanned folder work as before.
- winget manifests use schema 1.28.

No finding changes since 0.2.68.

## Verify

```
qshift verify checksums.txt.sig
```

