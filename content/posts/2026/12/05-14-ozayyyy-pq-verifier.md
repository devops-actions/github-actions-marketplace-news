---
title: Delivered Post-Quantum Verifier
date: 2026-12-05 14:36:56 +00:00
tags:
  - ozayyyy
  - GitHub Actions
draft: false
repo: https://github.com/ozayyyy/pq-verifier
marketplace: https://github.com/marketplace/actions/delivered-post-quantum-verifier
version: v0.3.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The Delivered Post-Quantum Verifier is a tool that analyzes TLS handshake data to determine the support for post-quantum key exchange and authentication mechanisms. It identifies if a server offers X25519MLKEM768, supports hybrid key exchanges, or silently falls back to classical methods when necessary. The action also checks for SLH-DSA leaves on a classical chain and flags P-256 CA keys in the certificate chain as potential issues for Chrome's March 2027 update.
---


Version updated for **https://github.com/ozayyyy/pq-verifier** to version **v0.3.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/delivered-post-quantum-verifier) to find the latest changes.

## Action Summary

The Delivered Post-Quantum Verifier is a tool that analyzes TLS handshake data to determine the support for post-quantum key exchange and authentication mechanisms. It identifies if a server offers X25519MLKEM768, supports hybrid key exchanges, or silently falls back to classical methods when necessary. The action also checks for SLH-DSA leaves on a classical chain and flags P-256 CA keys in the certificate chain as potential issues for Chrome's March 2027 update.

## What's Changed

Chrome stops trusting certificate chains containing a CA key using ECDSA P-256 from March 15, 2027. This release adds that check to the verifier.

- The prober now walks the certificate chain and flags any CA certificate using a P-256 key, naming the affected certificate. A P-256 leaf on a clean chain is not flagged, the rule applies to CA keys.
- New CI gate: dpqv tls <host> --gate --require no-p256-ca. It fails when a P-256 CA key is present, so a site can catch the problem in its build before March.
- New JSON fields p256_ca_keys and chrome_2027_blocked, plus matching CSV columns. No existing fields changed.

